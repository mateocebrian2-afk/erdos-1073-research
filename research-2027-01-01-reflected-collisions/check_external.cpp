#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
#include <omp.h>
using U=uint64_t;
struct Hit {U u,n;};
int main(int argc,char**argv){
 assert(argc==2); std::ifstream in(argv[1]);assert(in);std::vector<Hit> v;Hit h;
 while(in>>h.u>>h.n)v.push_back(h);assert(in.eof()&&v.size()==29985);
 const U X=1000000000000ULL;
 std::vector<bool> composite(1000001,false);std::vector<U> primes;
 for(U p=2;p<=1000000;++p)if(!composite[p]){primes.push_back(p);if(p*p<=1000000)for(U j=p*p;j<=1000000;j+=p)composite[j]=true;}
 std::vector<std::vector<U>> factors(v.size());U loops=0;
 #pragma omp parallel for schedule(dynamic,16) reduction(+:loops)
 for(size_t j=0;j<v.size();++j){
  U u=v[j].u,n=v[j].n;assert(1<u&&u<=X&&1<n&&n<=1000000);
  assert(j==0 || v[j-1].u<u);
  U z=u;for(U p:primes){if(p*p>z)break;while(z%p==0){factors[j].push_back(p);z/=p;}}
  if(z>1)factors[j].push_back(z);
  assert(factors[j].size()>=2&&factors[j][0]>n);
  U prod=1;for(auto p:factors[j])prod*=p;assert(prod==u);
  // 64-bit multiplication is exact since u*n<=10^18<2^64.
  U r=1;for(U i=2;i<=n;++i)r=r*i%u;
  assert(r==u-1);loops+=n-1;
 }
 for(size_t j=0;j<v.size();++j){
  std::cout<<v[j].u<<" "<<v[j].n;for(U p:factors[j])std::cout<<" "<<p;std::cout<<"\n";
 }
 std::cerr<<"independently verified "<<v.size()<<" positive witnesses, "<<loops<<" modular steps\n";
}
