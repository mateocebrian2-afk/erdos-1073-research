#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
#include <cmath>
#include <algorithm>
#include <unordered_map>
#include <omp.h>
using U=uint64_t;
struct Hit {U u,m,p,q,a;};
U powmod(U a,U b,U p){U r=1;while(b){if(b&1)r=r*a%p;a=a*a%p;b>>=1;}return r;}
// Tonelli-Shanks for an odd prime <= sqrt(q/3), all products fit uint64_t.
U root(U a,U p){
 a%=p;if(!a)return 0;if(powmod(a,(p-1)/2,p)!=1)return p;
 if(p%4==3){U r=powmod(a,(p+1)/4,p);assert(r*r%p==a);return r;}
 U z=2;while(powmod(z,(p-1)/2,p)!=p-1)++z;
 U s=0,d=p-1;while(!(d&1)){d>>=1;++s;}
 U M=s,c=powmod(z,d,p),t=powmod(a,d,p),r=powmod(a,(d+1)/2,p);
 while(t!=1){
  U i=1,b=t*t%p;while(b!=1){b=b*b%p;++i;assert(i<M);}
  U g=powmod(c,U(1)<<(M-i-1),p);
  r=r*g%p;c=g*g%p;t=t*c%p;M=i;
 }
 assert(r*r%p==a);return r;
}
using Factors=std::vector<std::pair<U,unsigned>>;
U count_divisors(const Factors&f,size_t i,U a,U b,U C){
 if(i==f.size())return (a>b&&a<=C/a);
 U v=0,w=a;for(unsigned e=0;e<=f[i].second;++e){
  if(w>C/w)break; // all further factors only increase
  v+=count_divisors(f,i+1,w,b,C);
  if(e<f[i].second)w*=f[i].first;
 }
 return v;
}
// For prime q=3 mod 4, q>3, the only reduced form on |b|=a or a=c
// is the principal form (1,1,(q+1)/4). Others come in +/- b pairs.
// Sieve C_t=(q+(2t+1)^2)/4, then count its divisors a with b<a<=C_t/a.
U class_number(U q,const std::vector<U>&primes){
 assert(q>3&&q%4==3);
 U A=std::sqrt((long double)q/3);
 while(3*(A+1)*(A+1)<=q)++A;while(3*A*A>q)--A;
 size_t N=(A+1)/2;
 std::vector<U> C(N),rem(N);std::vector<Factors> factors(N);
 for(size_t t=0;t<N;++t){U b=2*t+1;C[t]=rem[t]=(q+b*b)/4;}
 auto divide=[&](size_t t,U p){unsigned v=0;while(rem[t]%p==0){rem[t]/=p;++v;}if(v)factors[t].push_back({p,v});};
 for(size_t t=0;t<N;++t)divide(t,2);
 for(U p:primes){
  if(p==2)continue;if(p>A)break;
  U r=root((p-q%p)%p,p);if(r==p)continue;
  assert(r>0);
  U start1=(r+p-1)%p*((p+1)/2)%p;
  U start2=(p-r+p-1)%p*((p+1)/2)%p;assert(start1!=start2);
  for(size_t t=start1;t<N;t+=p){assert(rem[t]%p==0);divide(t,p);}
  for(size_t t=start2;t<N;t+=p){assert(rem[t]%p==0);divide(t,p);}
 }
 U h=1;
 for(size_t t=0;t<N;++t){
   if(rem[t]>1)factors[t].push_back({rem[t],1}); // must be prime: sqrt(C_t)<=A
   U prod=1;for(auto [p,e]:factors[t])for(unsigned j=0;j<e;++j)prod*=p;
   assert(prod==C[t]);h+=2*count_divisors(factors[t],0,1,2*t+1,C[t]);
 }
 return h;
}
int main(int argc,char**argv){
 assert(argc==2);std::ifstream in(argv[1]);assert(in);std::vector<Hit> v;Hit h;
 while(in>>h.u>>h.m>>h.p>>h.q>>h.a)v.push_back(h);assert(in.eof()&&v.size()==6998);
 const U B=100000;std::vector<bool> c(B+1);std::vector<U> primes;
 for(U p=2;p<=B;++p)if(!c[p]){primes.push_back(p);if(p*p<=B)for(U j=p*p;j<=B;j+=p)c[j]=true;}
 // q primes were selected independently and will all be checked by trial division.
 auto prime=[&](U p){assert(p<=B*B);if(p<2)return false;for(U d:primes){if(d>p/d)break;if(p%d==0)return p==d;}return true;};
 std::vector<U> hs(v.size());
 U negative=0;
 #pragma omp parallel for reduction(+:negative) schedule(dynamic,4)
 for(size_t j=0;j<v.size();++j){assert(prime(v[j].q));hs[j]=class_number(v[j].q,primes);assert(hs[j]%2);negative+=(hs[j]%4==1);}
 for(size_t j=0;j<v.size();++j){auto h=v[j];std::cout<<h.u<<" "<<h.m<<" "<<h.p<<" "<<h.q<<" "<<h.a<<" "<<hs[j]<<" "<<(hs[j]%4==1)<<"\n";}
 std::cerr<<"computed exact reduced-form class numbers for "<<v.size()<<" candidates; h=1 mod 4 for "<<negative<<"\n";
}
