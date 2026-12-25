// Fixed a=1. Exact marginal numerators and diagnostic Fourier partial sums.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using U=uint64_t;
struct Row{
    int q,k,b;
    U n=0,hits=0,x=0,y=0;
    long double band[6]={};
};
int main(int argc,char**argv){
    int bound=argc>1?atoi(argv[1]):1048576;
    assert(1000<=bound && bound<=4194304);
    std::vector<char> prime(bound+1,1);
    prime[0]=prime[1]=0;
    for(int i=2;i*i<=bound;i++)if(prime[i])
        for(int j=i*i;j<=bound;j+=i)prime[j]=0;
    std::vector<Row> out;
    #pragma omp parallel for schedule(dynamic,128)
    for(int q=1000;q<=bound;q++){
        if(!prime[q] || (q%9!=4 && q%9!=7))continue;
        int k=1;
        while(16*(k+1)*(k+1)<q)++k;
        int b=k+1;
        while(!prime[b])++b;
        assert(b<=2*k && (b+k)*(b+k)<q);
        Row row{q,k,b};
        U inv=UINT64_MAX/q;
        auto red=[&](U a){
            U r=a-U((__uint128_t(a)*inv)>>64)*q;
            return r>=U(q)?r-q:r;
        };
        auto power=[&](U a,int t){
            U v=1;
            for(;t;t/=2,a=red(a*a))if(t%2)v=red(v*a);
            return v;
        };
        // Precompute the small sets on which either tent is nonzero.
        std::vector<int> left(q),right(q);
        U ib=power(b,q-2);
        for(int r=1-k;r<k;r++){
            U v=red(ib*(b+r));
            left[v]=k-std::abs(r);
            right[power(v,q-2)]=k-std::abs(r);
        }
        int H[]={1,8,64,int(std::sqrt(q)),q/8,q/4};
        double pi=std::acos(-1.);
        U f=1;
        for(int d=2;3*d+1<q;d+=2){
            f=red(f*red(U(d-1)*d));
            if((q-d)%4!=3 || !prime[q-d] || U(d)*d<U(q))continue;
            row.n++;
            row.hits+=f==1;
            row.x+=left[f];
            row.y+=right[f];
            assert(left[f]*right[f]==(f==1?k*k:0));
            int r=int(f)-1;
            if(2*r>q)r-=q;
            double den=std::sin(pi*r/q);
            for(int j=0;j<6;++j){
                int64_t t=(int64_t(2*H[j]+1)*r)%(2*q);
                row.band[j]+=r?std::sin(pi*t/q)/den-1:2*H[j];
            }
        }
        #pragma omp critical
        out.push_back(row);
    }
    std::sort(out.begin(),out.end(),[](auto &a,auto &b){return a.q<b.q;});
    puts("q K b n hits X Y h1 h8 h64 hsqrt heighth hquarter");
    for(auto &r:out){
        printf("%d %d %d %llu %llu %llu %llu",r.q,r.k,r.b,
               (unsigned long long)r.n,(unsigned long long)r.hits,
               (unsigned long long)r.x,(unsigned long long)r.y);
        for(auto t:r.band)printf(" %.12Lf",t/r.q);
        puts("");
    }
}
