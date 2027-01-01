#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
#include <omp.h>
using U=uint64_t;
struct Hit {U u,m,p,q,a;};
struct Mod {
  U q,mu;
  explicit Mod(U q):q(q),mu((U)(((__uint128_t)1<<64)/q)){}
  U mul(U a,U b)const{
    // Here a*b is known to fit in uint64_t. Since mu=floor(2^64/q),
    // the multiply-high quotient differs from floor(a*b/q) by at most 1.
    U x=a*b;
    U c=(U)((__uint128_t(x)*mu)>>64),r=x-c*q;
    return r>=q?r-q:r;
  }
};
U fact(U n,U q){
  assert((__uint128_t)(q-1)*n<=UINT64_MAX);
  Mod mod(q); U f=1;
  for(U i=2;i<=n;++i)f=mod.mul(f,i);
  return f;
}
int main(int argc,char**argv){
 assert(argc==2);std::ifstream in(argv[1]);assert(in);
 std::vector<Hit> v;Hit h;while(in>>h.u>>h.m>>h.p>>h.q>>h.a)v.push_back(h);assert(in.eof()&&v.size()==6998);
 const U B=100000;std::vector<bool> comp(B+1);std::vector<U> primes;
 for(U p=2;p<=B;++p)if(!comp[p]){primes.push_back(p);if(p*p<=B)for(U j=p*p;j<=B;j+=p)comp[j]=true;}
 auto prime=[&](U p){assert(p<=B*B);if(p<2)return false;for(U d:primes){if(d>p/d)break;
   if(p%d==0)return p==d;}return true;};
 std::vector<U> signs(v.size());U loops=0,steps=0,negative=0;
 #pragma omp parallel for reduction(+:loops,steps,negative) schedule(dynamic,1)
 for(size_t j=0;j<v.size();++j){
  auto h=v[j];
  assert(h.p<h.q&&h.a%2&&h.m%2&&h.m+h.a==h.p-1&&2*h.m+1==h.q&&h.q%4==3&&h.q>3&&(__uint128_t)h.p*h.q==h.u);
  assert(prime(h.p)&&prime(h.q));
  assert(fact(h.a,h.p)==h.p-1);steps+=h.a-1;
  U r=fact(h.m,h.q);assert(r==1||r==h.q-1);
  // Cross-check Barrett against ordinary division at all steps for small q.
  if(h.q<=100000){U f=1;for(U i=2;i<=h.m;++i)f=f*i%h.q;assert(f==r);}
  signs[j]=r==h.q-1;negative+=signs[j];loops+=h.m-1;
 }
 for(size_t j=0;j<v.size();++j){auto h=v[j];std::cout<<h.u<<" "<<h.m<<" "<<h.p<<" "<<h.q<<" "<<h.a<<" "<<signs[j]<<"\n";}
 std::cerr<<"candidates "<<v.size()<<" negative midpoint signs "<<negative<<" original witness modular steps "<<steps<<" midpoint modular steps "<<loops<<"\n";
}
