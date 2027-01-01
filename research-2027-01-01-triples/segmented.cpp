#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <cstdint>
#include <algorithm>
#include <cassert>
#include <cmath>
#include <fstream>
#include <string>
using namespace std;
using Z=mpz_class;
using U=uint64_t;
Z gcdz(const Z&a,const Z&b){Z g;mpz_gcd(g.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return g;}
Z product(vector<Z> v) {
 while(v.size()>1){
  size_t n=v.size();for(size_t j=0;j<n/2;++j)v[j]=v[2*j]*v[2*j+1];
  if(n%2)v[n/2]=move(v[n-1]);v.resize((n+1)/2);
 }
 return v.empty()?Z(1):move(v[0]);
}
int main(int argc,char**argv){
 uint32_t N=argc>1?stoul(argv[1]):2048;
 U L=argc>2?stoull(argv[2]):(1ull<<30)+1, Q=argc>3?stoull(argv[3]):(1ull<<33);
 U width=argc>4?stoull(argv[4]):(1ull<<25);
 assert(L>=2 && L<=Q && sizeof(unsigned long)>=8);
 U root=sqrt((long double)Q);while((root+1)*(root+1)<=Q)++root;while(root*root>Q)--root;
 vector<bool> small(root+1);
 vector<U> base;
 for(U p=2;p<=root;++p)if(!small[p]){
  base.push_back(p);
  for(U j=p*p;j<=root;j+=p)small[j]=true;
 }
 vector<vector<Z>> tree(1);
 Z fac=1;
 for(U n=1;n<=N;++n){fac*=n;tree[0].push_back(fac+1);}
 while(tree.back().size()>1){
  const auto& v=tree.back();vector<Z> w((v.size()+1)/2);
  for(size_t j=0;j<w.size();++j){if(2*j+1<v.size())w[j]=v[2*j]*v[2*j+1];else w[j]=v[2*j];}
  tree.push_back(move(w));
 }
 const Z& F=tree.back()[0];
 U segments=(Q-L+width)/width;
 vector<vector<U>> hits(segments); vector<U> primecounts(segments);
 vector<Z> gs(segments);
 #pragma omp parallel for schedule(dynamic)
 for(U s=0;s<segments;++s){
  U lo=L+s*width,hi=min(Q,lo+width-1);
  vector<bool> c(hi-lo+1);
  for(U p:base){if(p*p>hi)break;U first=max(p*p,((lo+p-1)/p)*p);for(U j=first;j<=hi;j+=p)c[j-lo]=true;}
  vector<U> primes;
  for(U j=lo;j<=hi;++j)if(!c[j-lo])primes.push_back(j);
  primecounts[s]=primes.size();
  const U B=4096;vector<Z> chunks((primes.size()+B-1)/B);
  for(U j=0;j<chunks.size();++j){
   vector<Z> v;
   for(U i=j*B;i<min((j+1)*B,(U)primes.size());++i)v.emplace_back((unsigned long)primes[i]);
   chunks[j]=product(move(v));
  }
  Z M=product(chunks);
  Z G=gcdz(F,M);gs[s]=G;M=0;
  Z recover=1;
  for(U j=0;j<chunks.size();++j){
   Z h=gcdz(G,chunks[j]);if(h==1)continue;
   for(U i=j*B;i<min((j+1)*B,(U)primes.size()) && h!=1;++i){
    unsigned long p=primes[i];
    if(mpz_divisible_ui_p(h.get_mpz_t(),p)){hits[s].push_back(p);recover*=p;mpz_divexact_ui(h.get_mpz_t(),h.get_mpz_t(),p);}
   }
   assert(h==1);
  }
  assert(recover==G);
  #pragma omp critical
  cerr<<"segment "<<s<<" "<<lo<<" "<<hi<<" "<<primecounts[s]<<" "<<hits[s].size()<<"\n";
 }
 Z G=product(gs);vector<U> active;
 U totalp=0;for(U s=0;s<segments;++s){totalp+=primecounts[s];for(auto p:hits[s])active.push_back(p);}
 Z check=1;for(auto p:active)check*=p;assert(check==G);
 vector<Z> par{G};
 for(int l=(int)tree.size()-2;l>=0;--l){
  vector<Z> g(tree[l].size());
  #pragma omp parallel for schedule(dynamic)
  for(size_t j=0;j<g.size();++j)g[j]=gcdz(par[j/2],tree[l][j]);
  par=move(g);
 }
 size_t total=0;for(U j=0;j<par.size();++j){
  for(auto p:active)if(mpz_divisible_ui_p(par[j].get_mpz_t(),p)){cout<<j+1<<" "<<p<<"\n";mpz_divexact_ui(par[j].get_mpz_t(),par[j].get_mpz_t(),p);++total;}
  assert(par[j]==1);
 }
 cerr<<"RESULT "<<N<<" "<<L<<" "<<Q<<" "<<totalp<<" "<<active.size()<<" "<<total<<"\n";
}
