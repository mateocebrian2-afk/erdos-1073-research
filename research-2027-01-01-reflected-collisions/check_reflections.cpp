#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
#include <set>
#include <omp.h>
using U=uint64_t;
struct Hit {U u,m,p,q,a,b;int ra,rb;};
bool prime(U p){if(p<2)return false;for(U d=2;d<=p/d;++d)if(p%d==0)return false;return true;}
U factmod(U n,U modulus){U r=1;for(U i=2;i<=n;++i)r=(__uint128_t(r)*i)%modulus;return r;}
int main(int argc,char**argv){
 assert(argc==2);std::ifstream in(argv[1]);assert(in);std::vector<Hit> v;Hit h;
 while(in>>h.u>>h.m>>h.p>>h.q>>h.a>>h.b>>h.ra>>h.rb)v.push_back(h);
 assert(in.eof()&&v.size()==226);std::set<U> seen;
 for(auto h:v)assert(seen.insert(h.u).second);
 U smallsteps=0,bigsteps=0,both=0;
 #pragma omp parallel for reduction(+:smallsteps,bigsteps,both) schedule(dynamic)
 for(size_t j=0;j<v.size();++j){
  auto h=v[j];
  assert(h.p<h.q&&prime(h.p)&&prime(h.q)&&h.u==h.p*h.q&&h.m<h.p&&h.u>1000000000000ULL);
  assert(h.ra||h.rb);
  if(h.ra){assert(h.a%2&&h.a+h.m==h.p-1);}else assert(h.a==h.m);
  if(h.rb){assert(h.b%2&&h.b+h.m==h.q-1);}else assert(h.b==h.m);
  assert(factmod(h.a,h.p)==h.p-1&&factmod(h.b,h.q)==h.q-1);
  // Completely direct test of the LARGE witness modulo the composite.
  assert(factmod(h.m,h.u)==h.u-1);
  smallsteps+=h.a-1+h.b-1;bigsteps+=h.m-1;both+=h.ra&&h.rb;
 }
 std::cout<<"certified "<<v.size()<<" new distinct reflected semiprimes; both reflected "<<both
          <<"; input modular steps "<<smallsteps<<"; direct large-witness modular steps "<<bigsteps<<"\n";
}
