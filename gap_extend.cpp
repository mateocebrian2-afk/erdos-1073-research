// Build with g++ -O3 -std=c++17 -fopenmp gap_extend.cpp -o gap_extend
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <utility>
#include <vector>
using U = uint64_t;
int main(int argc,char **argv){
    int bound=argc>1?atoi(argv[1]):8388608;
    assert(1000<=bound && bound<=(1<<24));
    std::vector<char> prime(bound+1,1);
    for(int q=2;q*q<=bound;q++) if(prime[q])
        for(int i=q*q;i<=bound;i+=q)prime[i]=0;
    std::vector<std::pair<int,int>> hits;
    #pragma omp parallel for schedule(dynamic,128)
    for(int q=1000;q<=bound;q++){
        if(!prime[q] || (q%9!=4 && q%9!=7))continue;
        U reciprocal=UINT64_MAX/q;
        auto reduce=[&](U x){
            U r=x-U((__uint128_t(x)*reciprocal)>>64)*q;
            return r>=U(q)?r-q:r;
        };
        U f=1;
        for(int d=2;3*d+1<q;d+=2){
            f=reduce(f*reduce(U(d-1)*d));
            if(f==1 && U(d)*d>=U(q) && (q-d)%4==3){
                #pragma omp critical
                hits.emplace_back(q,d);
            }
        }
    }
    std::sort(hits.begin(),hits.end());
    puts("q u d");
    for(auto [q,d]:hits)printf("%d %d %d\n",q,q-d,d);
}
