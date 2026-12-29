#include <bits/stdc++.h>
#include <immintrin.h>
#include <omp.h>
using namespace std;
using Z=uint64_t;
struct Bloque {
    __m512d f, q, inv, target;
    void init(const unsigned int *s) {
        q=_mm512_cvtepu32_pd(_mm256_loadu_si256((const __m256i*)s));
        f=_mm512_set1_pd(1.0); inv=_mm512_div_pd(f,q);
        target=_mm512_sub_pd(q,f);
    }
    inline unsigned paso(__m512d t) {
        const auto x=_mm512_mul_pd(f,t);
        const auto e=_mm512_fmsub_pd(f,t,x);
        const auto a=_mm512_roundscale_pd(_mm512_mul_pd(x,inv),_MM_FROUND_TO_NEAREST_INT | _MM_FROUND_NO_EXC);
        f=_mm512_add_pd(_mm512_fnmadd_pd(a,q,x),e);
        return _mm512_cmp_pd_mask(f,_mm512_set1_pd(-1.0),_CMP_EQ_OQ) |
               _mm512_cmp_pd_mask(f,target,_CMP_EQ_OQ);
    }
};
int main(int argc,char**argv){
    const int K=argc>1?atoi(argv[1]):17;
    const int J=argc>2?atoi(argv[2]):30;
    assert(6<=K&&K<=17&&K<J&&J<=30);
    const unsigned P=1u<<K,Q=1u<<J;
    vector<bool> prime(Q+1,true);
    prime[0]=prime[1]=0;
    for(unsigned i=2;i*i<=Q;i++)if(prime[i])for(unsigned j=i*i;j<=Q;j+=i)prime[j]=0;
    vector<unsigned> ps;
    for(unsigned q=3;q<=Q;++q)if(prime[q])ps.push_back(q);
    size_t n=ps.size();
    constexpr int B=6;
    while(ps.size()%(8*B))ps.push_back(ps.back());
    vector<pair<unsigned,unsigned>> result;
    double start=omp_get_wtime();
    cerr<<"P="<<P<<" Q="<<Q<<" primos impares="<<n<<endl;
    #pragma omp parallel
    {
        vector<pair<unsigned,unsigned>> my;
        #pragma omp for schedule(dynamic,32)
        for(size_t i=0;i<ps.size();i+=8*B) {
            Bloque v[B];
            for(int j=0;j<B;j++)v[j].init(&ps[i+8*j]);
            const unsigned last=min(P,ps[i+8*B-1]);
            for(unsigned d=2;d+1<last;d+=2){
                auto t=_mm512_set1_pd(double(Z(d)*(d-1)));
                Z mask=0;
                #pragma GCC unroll 6
                for(int j=0;j<B;j++)mask|=Z(v[j].paso(t))<<(8*j);
                if(__builtin_expect(mask!=0,0)){
                    unsigned p=d+1;
                    if(!prime[p])continue;
                    while(mask){
                        size_t at=i+__builtin_ctzll(mask);
                        unsigned q=ps[at];
                        if(at<n && q>p )my.emplace_back(p,q);
                        mask&=mask-1;
                    }
                }
            }
        }
        #pragma omp critical
        result.insert(result.end(),my.begin(),my.end());
    }
    sort(result.begin(),result.end());
    cout<<"p\tq\n";
    for(auto [p,q]:result)cout<<p<<"\t"<<q<<"\n";
    cerr<<"parejas="<<result.size()<<" segundos="<<omp_get_wtime()-start<<endl;
}
