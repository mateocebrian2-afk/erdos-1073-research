// g++ -O3 -std=c++17 -fopenmp scalar_scan.cpp -o scalar_scan
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using u64=uint64_t;
struct Mod {
    u64 q,mu;
    Mod(int n):q(n),mu(UINT64_MAX/n){}
    inline u64 red(u64 a) const {
        u64 b=a-(u64)(((__uint128_t)a*mu)>>64)*q;
        return b>=q ? b-q:b;
    }
    int power(u64 a,int n) const {
        u64 b=1;
        for(;n;n/=2,a=red(a*a)) if(n%2)b=red(a*b);
        return (int)b;
    }
};
struct Row {int q,p,k,root,sign;};
int main(int argc,char** argv){
    int bound=argc>1?atoi(argv[1]):1000000;
    assert(1000<=bound && bound<=(1<<24));
    std::vector<char> prime(bound+1,1);
    prime[0]=prime[1]=0;
    for(int i=2;i*i<=bound;++i)if(prime[i])
        for(int j=i*i;j<=bound;j+=i)prime[j]=0;
    std::vector<Row> hits;
    #pragma omp parallel for schedule(dynamic,128)
    for(int q=1000;q<=bound;++q){
        if(!prime[q] || (q%9!=4 && q%9!=7))continue;
        Mod md(q);
        int m=(q-1)/3, a=1;
        for(int g=2;a==1;g++) a=md.power(g,m);
        int b=q-1-a;
        assert(md.red((u64)a*a)==(u64)b && a!=b);
        if(a>b)std::swap(a,b);
        auto record=[&](int p,int k,int r) {
            if(p%4!=3 || !prime[p] || p<=2*m+1 || p>=q)return;
            int sign=-1;
            if(k==2) {
                Mod mp(p);
                u64 y=1;
                for(int j=2;j<=p/2;j++) y=mp.red(y*j);
                assert(y==1 || y==u64(p-1));
                sign=y==1?1:-1;
            }
            #pragma omp critical
            hits.push_back({q,p,k,r,sign});
        };
        // At even d=q-p Wilson gives -(p-1)! = 1/d!.
        // At odd n=(p-1)/2 use -n! directly. Labels 0,1,2 encode 1,a,b.
        u64 f=1;
        for(int d=2;d<=m;d+=2){
            f=md.red(f*md.red(u64(d-1)*d));
            if(f==1 || f==(u64)a || f==(u64)b)
                record(q-d,1,f==1?0:(f==(u64)a?2:1));
        }
        f=md.red(f*(m+1));
        for(int n=m+1;n<q/2;n+=2){
            if(f==u64(q-1) || f==u64(q-a) || f==u64(q-b))
                record(2*n+1,2,f==u64(q-1)?0:(f==u64(q-a)?1:2));
            f=md.red(f*md.red(u64(n+1)*(n+2)));
        }
    }
    std::sort(hits.begin(),hits.end(),[](auto x,auto y){
        if(x.q!=y.q)return x.q<y.q;
        if(x.p!=y.p)return x.p<y.p;
        return x.k<y.k;
    });
    puts("q\tp\tk\troot\tsign");
    for(auto h:hits)printf("%d\t%d\t%d\t%d\t%d\n",h.q,h.p,h.k,h.root,h.sign);
}
