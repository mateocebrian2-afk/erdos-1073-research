#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
#include <algorithm>
#include <tuple>
using U=uint64_t;
struct Row {U u,m,p,q,a; auto key()const{return std::tie(u,m,p,q,a);} bool operator<(const Row&r)const{return key()<r.key();} bool operator==(const Row&r)const{return key()==r.key();}};
int main(int argc,char**argv){
 assert(argc==2);std::ifstream in(argv[1]);assert(in);
 const U B=200000;std::vector<bool> c(B+1);std::vector<U> primes;
 for(U p=2;p<=B;++p)if(!c[p]){primes.push_back(p);if(p*p<=B)for(U j=p*p;j<=B;j+=p)c[j]=true;}
 auto prime=[&](U p){assert(p<=B*B);if(p<2)return false;for(U d:primes){if(d>p/d)break;if(p%d==0)return p==d;}return true;};
 U a,p,v,N=0,eligible=0;std::vector<Row> rows;
 while(in>>a>>p>>v){
  ++N;assert(a<p);
  if(a%2==0||p%2==0)continue;
  U m=p-1-a,q=2*m+1;
  if(q<=3||p>=q)continue;++eligible;
  if(!prime(q))continue;
  assert(prime(p));
  assert((__uint128_t)p*q<=UINT64_MAX);rows.push_back({p*q,m,p,q,a});
 }
 assert(in.eof()&&N==251638);
 std::sort(rows.begin(),rows.end());rows.erase(std::unique(rows.begin(),rows.end()),rows.end());
 assert(rows.size()==6998);
 for(auto r:rows)std::cout<<r.u<<" "<<r.m<<" "<<r.p<<" "<<r.q<<" "<<r.a<<"\n";
 std::cerr<<N<<" external incidences, "<<eligible<<" odd inputs with larger midpoint candidate, "<<rows.size()<<" deterministic prime candidates\n";
}
