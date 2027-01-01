/* Independent positive-edge verification, no floating-point arithmetic.
   g++ -O3 -std=c++17 -fopenmp central_obstructions_verify.cpp -o verify
   ./verify prime_edges.tsv weighted_obstructions.tsv
*/
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <set>
#include <string>
#include <vector>
#include <omp.h>
using U=uint64_t;
using namespace std;
bool prime(U p){
    if(p<2)return false;
    if(p%2==0)return p==2;
    for(U q=3;q*q<=p;q+=2)if(p%q==0)return false;return true;
}
int main(int argc,char**argv){
    assert(argc==3);
    set<array<U,6>> distinct;
    size_t J=0;
    {
        ifstream f(argv[1]);assert(f);
        string h;getline(f,h);assert(h=="X u v r k");
        U X,u,v,r,k;
        while(f>>X>>u>>v>>r>>k){assert(distinct.insert({X,u,v,r,k,1}).second);++J;}
        assert(f.eof());
    }
    {
        ifstream f(argv[2]);assert(f);
        string h;getline(f,h);assert(h=="X witness twice_weight kind u v r k");
        U X,i,w,u,v,r,k;string kind;
        while(f>>X>>i>>w>>kind>>u>>v>>r>>k){
            assert(w==1||w==2);
            distinct.insert({X,u,v,r,k,0});
        }
        assert(f.eof());
    }
    vector<array<U,6>> rows(distinct.begin(),distinct.end());
    #pragma omp parallel for schedule(dynamic)
    for(size_t i=0;i<rows.size();++i){
        auto [X,u,v,r,k,j]=rows[i];
        assert(X/2<=v&&v<u&&u<X&&u%2&&v%2&&X<r&&r<2*X);
        assert(prime(r)&&u+v-1==r&&u-v==2*k&&k>0);
        assert((prime(u)&&prime(v))==bool(j));
        assert(r<(1ULL<<25));
        U a=1,b=1;
        for(U t=1;t<=k;++t){a=a*(2*t-1)%r;b=4*b%r;}
        U a2=a*a%r;
        assert((k%2?(b+r-a2)%r:(b+a2)%r)==0);
    }
    cout<<"Verified "<<J<<" direct prime-prime edges and "<<rows.size()-J
        <<" distinct residual edges by trial division and exact modular arithmetic.\n";
}
