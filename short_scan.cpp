// Search even Wilson gaps d <= 4 sqrt(q) for prime q, q-d prime.
// AVX-512 discovery only. Every positive is rechecked by short_check.py.
#include <immintrin.h>
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <utility>
#include <vector>
#include <cstdint>
using namespace std;
int main(int argc, char **argv){
    const int top=argc>1?atoi(argv[1]):(1<<28);
    assert(1000<=top && top<=(1<<30));
    vector<bool> prime(top+1,true);
    prime[0]=prime[1]=false;
    for(int p=2;p*p<=top;p++)if(prime[p])
        for(int j=p*p;j<=top;j+=p)prime[j]=false;
    vector<int> ps;
    for(int i=1000;i<=top;i++)if(prime[i])ps.push_back(i);
    const int count=ps.size();
    while(ps.size()%32)ps.push_back(ps.back());
    vector<pair<int,int>> hits;
    #pragma omp parallel for schedule(dynamic,128)
    for(int b=0;b<count;b+=32){
        __m512d q[4],inv[4],v[4];
        const __m512d one=_mm512_set1_pd(1.0);
        for(int a=0;a<4;a++){
            q[a]=_mm512_cvtepi32_pd(_mm256_loadu_si256((const __m256i*)&ps[b+8*a]));
            inv[a]=_mm512_div_pd(one,q[a]);
            v[a]=one;
        }
        const int hi=int(sqrt(16.0*ps[b+31]))+1;
        for(int d=2;d<=hi;d+=2){
            const auto m=_mm512_set1_pd(double(d)*(d-1));
            unsigned mask=0;
            for(int a=0;a<4;a++){
                // Keep a signed remainder, nominally in [-q/2,q/2].
                const auto t=_mm512_mul_pd(v[a],m);
                const auto lo=_mm512_fmsub_pd(v[a],m,t);
                const auto h=_mm512_roundscale_pd(_mm512_mul_pd(t,inv[a]),_MM_FROUND_TO_NEAREST_INT|_MM_FROUND_NO_EXC);
                v[a]=_mm512_add_pd(_mm512_fnmadd_pd(h,q[a],t),lo);
                mask|=unsigned(_mm512_cmp_pd_mask(v[a],one,_CMP_EQ_OQ))<<(8*a);
            }
            while(mask){
                const int i=b+__builtin_ctz(mask);
                mask&=mask-1;
                const int r=ps[i];
                if(i<count && int64_t(d)*d<=16LL*r && prime[r-d]){
                    #pragma omp critical
                    hits.emplace_back(r,d);
                }
            }
        }
    }
    sort(hits.begin(),hits.end());
    puts("q d");
    for(auto [q,d]:hits)printf("%d %d\n",q,d);
}
