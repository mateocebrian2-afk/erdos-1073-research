/* Exact near-endpoint factorial sieve. All arithmetic GMP / unsigned integer.
   Build: g++ -O3 -std=c++17 -fopenmp endpoint_gcd.cpp -lgmpxx -lgmp -o endpoint_gcd
   Run: OMP_NUM_THREADS=8 ./endpoint_gcd 1048576 2097152 1 128
   Arguments X, Y, multiplier for sqrt(p), offset block size. q in (X,Y].
*/
#include <gmpxx.h>
#include <omp.h>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <vector>
#include <cmath>
using U=unsigned long;
using Z=mpz_class;
using namespace std;

static Z gcdz(const Z&a,const Z&b) {
    Z c; mpz_gcd(c.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t()); return c;
}
static U isqrt(U n) {
    U s=(U)sqrt((long double)n);
    while ((__uint128_t)(s+1)*(s+1)<=n)++s;
    while ((__uint128_t)s*s>n)--s;
    return s;
}
static Z product(vector<Z> v) {
    if(v.empty())return 1;
    while(v.size()>1){
        vector<Z> w;w.reserve((v.size()+1)/2);
        for(size_t i=0;i<v.size();i+=2)
            if(i+1==v.size())w.push_back(move(v[i]));
            else w.emplace_back(v[i]*v[i+1]);
        v=move(w);
    }
    return move(v[0]);
}
static Z primeprod(const vector<U>&ps, size_t a,size_t b) {
    vector<Z> v; v.reserve((b-a+31)/32);
    for(size_t i=a;i<b;){
        Z z=1;size_t j=min(b,i+32);
        for(;i<j;++i)z*=ps[i];
        v.push_back(move(z));
    }
    return product(move(v));
}
// Store one exact offset block tree. Re-use the gcd of each parent without
// removing its factors when descending siblings: a prime can hit both!
struct Block {
    U first,last; vector<vector<Z>> tree;
    Block(U a,U b):first(a),last(b) {
        vector<Z> leaves;leaves.reserve(b-a+1);
        Z f;mpz_fac_ui(f.get_mpz_t(),a);
        for(U e=a;e<=b;++e){
            if(e!=a) f*=e;
            if(e%2==0) leaves.emplace_back(f-1);
            else leaves.emplace_back(f+1);
        }
        tree.push_back(move(leaves));
        while(tree.back().size()>1){
            auto &v=tree.back();vector<Z> w;w.reserve((v.size()+1)/2);
            for(size_t i=0;i<v.size();i+=2)
                if(i+1<v.size())w.emplace_back(v[i]*v[i+1]); else w.push_back(v[i]);
            tree.push_back(move(w));
        }
    }
    void descend(size_t level,size_t i,const Z& g,vector<pair<U,Z>>&out)const{
        if(g==1)return;
        if(level==0){out.emplace_back(first+i,g);return;}
        const auto &v=tree[level-1];
        for(size_t j=2*i;j<min(2*i+2,v.size());++j){
            Z h=gcdz(g,v[j]);descend(level-1,j,h,out);
        }
    }
    vector<pair<U,Z>> solve(const Z&M)const{
        vector<pair<U,Z>> out;
        Z g=gcdz(M,tree.back()[0]);descend(tree.size()-1,0,g,out);return out;
    }
};
int main(int argc,char**argv){
    static_assert(sizeof(U)>=8);
    assert(argc==5);
    U X=stoul(argv[1]),Y=stoul(argv[2]),k=stoul(argv[3]),B=stoul(argv[4]);
    assert(X>=100 && X<Y && Y<= (1UL<<31) && 1<=k && k<=4 && B>0);
    U H=isqrt(k*k*Y);
    assert(H+2<X);
    U lo=X-H; // includes any possible smaller prime in a qualifying pair
    vector<bool> prime(Y+1,true);prime[0]=prime[1]=false;
    for(U p=2;p*p<=Y;++p)if(prime[p])for(U j=p*p;j<=Y;j+=p)prime[j]=false;
    vector<U> ps;for(U p=lo;p<=Y;++p)if(prime[p])ps.push_back(p);
    auto start=chrono::steady_clock::now();
    const size_t PCHUNK=4096, C=(ps.size()+PCHUNK-1)/PCHUNK;
    vector<Z> chunks(C);
    #pragma omp parallel for schedule(dynamic)
    for(size_t c=0;c<C;++c)chunks[c]=primeprod(ps,c*PCHUNK,min(ps.size(),(c+1)*PCHUNK));
    Z M=product(move(chunks));
    cerr<<"prime range "<<lo<<" "<<Y<<" count "<<ps.size()<<" Mbits "<<mpz_sizeinbase(M.get_mpz_t(),2)<<endl;
    vector<vector<pair<U,Z>>> blockhits((H+B-1)/B);
    #pragma omp parallel for schedule(dynamic)
    for(size_t i=0;i<blockhits.size();++i){
        U a=i*B+1,b=min(H,a+B-1);
        Block block(a,b);blockhits[i]=block.solve(M);
        #pragma omp critical
        { if (i%32==0)cerr<<"block "<<i<<" / "<<blockhits.size()<<endl; }
    }
    vector<pair<U,Z>> hits;Z G=1;
    for(auto &v:blockhits)for(auto &h:v){
        // lcm of leaf gcds divides the squarefree prime product M.
        mpz_lcm(G.get_mpz_t(),G.get_mpz_t(),h.second.get_mpz_t());
        hits.push_back(move(h));
    }
    vector<vector<U>> chunkprimes(C);
    #pragma omp parallel for schedule(dynamic)
    for(size_t c=0;c<C;++c){
        size_t a=c*PCHUNK,b=min(ps.size(),(c+1)*PCHUNK);
        Z g=gcdz(G,primeprod(ps,a,b));
        if(g==1)continue;
        for(size_t i=a;i<b;++i)if(mpz_divisible_ui_p(g.get_mpz_t(),ps[i])){
            chunkprimes[c].push_back(ps[i]);g/=ps[i];
        }
        assert(g==1);
    }
    vector<U> active;Z check=1;
    for(auto &v:chunkprimes)for(U p:v){active.push_back(p);check*=p;}
    assert(check==G);
    map<U,vector<U>> groups;
    size_t incidence=0,all_incidence=0;
    for(auto &[e,g]:hits){
        Z h=g;
        for(U p:active)if(mpz_divisible_ui_p(h.get_mpz_t(),p)){
            h/=p;++all_incidence;
            if(e*e<=k*k*p && p>e+1){groups[p-1-e].push_back(p);++incidence;}
        }
        assert(h==1);
    }
    // Zero-offset hits are all primes, but only need those sharing a group
    // with an actual positive offset. Distinct p with same n give a pair.
    map<pair<U,U>,set<U>> pairs;
    set<pair<U,U>> wilson, nonwilson;
    for(auto &[n,v]:groups){
        if(n+1<=Y && n+1>=lo && prime[n+1])v.push_back(n+1);
        sort(v.begin(),v.end());assert(adjacent_find(v.begin(),v.end())==v.end());
        for(size_t i=0;i<v.size();++i)for(size_t j=i+1;j<v.size();++j){
            U p=v[i],q=v[j];if(q<=X)continue;
            assert(p>n&&q>n);
            U ep=p-1-n,eq=q-1-n;
            assert(ep*ep<=k*k*p && eq*eq<=k*k*q);
            pair<U,U> t={p,q};pairs[t].insert(n);
            if(ep==0)wilson.insert(t);else nonwilson.insert(t);
        }
    }
    cout<<"p q n ep eq\n";
    for(auto &[t,ns]:pairs)for(U n:ns)cout<<t.first<<" "<<t.second<<" "<<n<<" "<<t.first-1-n<<" "<<t.second-1-n<<"\n";
    cerr<<"X "<<X<<" Y "<<Y<<" k "<<k<<" H "<<H
        <<" active "<<active.size()<<" raw_positive_offset_incidence "<<all_incidence
        <<" filtered_positive_offset_incidence "<<incidence<<" groups "<<groups.size()
        <<" pairs "<<pairs.size()<<" Wilson "<<wilson.size()<<" nonWilson "<<nonwilson.size()
        <<" nonWilson_only "<<count_if(nonwilson.begin(),nonwilson.end(),[&](const auto&t){return !wilson.count(t);})
        <<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
}
