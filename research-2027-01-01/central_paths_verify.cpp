/* Independent exact verifier of small path subgraph from the prior scan.
   Only positive edges claimed. No claim that prior scan was exhaustive. */
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <set>
#include <array>
#include <omp.h>
using U=uint64_t;
using namespace std;
bool prime(U p){
    if(p<2)return false;
    if(p%2==0)return p==2;
    for(U q=3;q*q<=p;q+=2)if(p%q==0)return false;
    return true;
}
int main(){
    string header;getline(cin,header);assert(header=="X v p r k");
    vector<array<U,5>> rows;array<U,5> t;
    while(cin>>t[0]>>t[1]>>t[2]>>t[3]>>t[4])rows.push_back(t);
    assert(cin.eof()&& !rows.empty());
    set<array<U,5>> distinct(rows.begin(),rows.end());assert(distinct.size()==rows.size());
    #pragma omp parallel for schedule(dynamic)
    for(size_t i=0;i<rows.size();++i){
        auto [X,v,p,r,k]=rows[i];
        assert(X/2<=v&&v<X&&X/2<=p&&p<X&&v%2&&p%2&&X<r&&r<2*X);
        assert(prime(r)&&prime(p)&&!prime(v)&&p+v-1==r&& (p>v?p-v:v-p)==2*k&&k>0);
        // r < 2^25 for this certificate, so products fit in 64 bits.
        assert(r<(1ULL<<25));
        U a=1,b=1;
        for(U j=1;j<=k;++j){a=a*(2*j-1)%r;b=4*b%r;}
        U a2=a*a%r;
        assert((k%2 ? (b+r-a2)%r : (b+a2)%r)==0);
    }
    cout<<"Verified "<<rows.size()<<" distinct path edges by trial division and direct modular arithmetic.\n";
}
