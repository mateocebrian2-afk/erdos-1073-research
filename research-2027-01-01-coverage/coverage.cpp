#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <cstdint>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <string>
using namespace std;
using Z=mpz_class;
Z gcdz(const Z&a,const Z&b){Z g;mpz_gcd(g.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return g;}
Z product(vector<Z> v) {
 while(v.size()>1){
  vector<Z> w((v.size()+1)/2);
  #pragma omp parallel for schedule(dynamic)
  for(size_t j=0;j<w.size();++j){if(2*j+1<v.size())w[j]=v[2*j]*v[2*j+1];else w[j]=move(v[2*j]);}
  v=move(w);
 }
 return v.empty()?Z(1):move(v[0]);
}
int main(int argc,char**argv){
 uint32_t N=argc>1?stoul(argv[1]):4096,Q=argc>2?stoul(argv[2]):(1u<<30);
 vector<bool> composite(size_t(Q)+1,false);
 vector<uint32_t> primes;
 for(uint32_t p=2;p<=Q;++p)if(!composite[p]){
  primes.push_back(p);
  if(uint64_t(p)*p<=Q)for(uint64_t j=uint64_t(p)*p;j<=Q;j+=p)composite[j]=true;
 }
 cerr<<"primes "<<primes.size()<<"\n";
 const size_t B=4096;
 vector<Z> chunks((primes.size()+B-1)/B);
 #pragma omp parallel for schedule(dynamic)
 for(size_t c=0;c<chunks.size();++c){
  vector<Z> v;
  for(size_t i=c*B;i<min((c+1)*B,primes.size());++i)v.emplace_back((unsigned long)primes[i]);
  // Pairing is deliberately local, not nested OpenMP.
  while(v.size()>1){
   size_t n=v.size(); for(size_t j=0;j<n/2;++j)v[j]=v[2*j]*v[2*j+1];
   if(n%2)v[n/2]=move(v[n-1]);v.resize((n+1)/2);
  }
  chunks[c]=move(v[0]);
 }
 cerr<<"blocks "<<chunks.size()<<"\n";
 Z M=product(chunks);
 cerr<<"primorial bits "<<mpz_sizeinbase(M.get_mpz_t(),2)<<"\n";
 vector<vector<Z>> tree(1);
 Z fac=1;
 for(uint32_t n=1;n<=N;++n){fac*=n;tree[0].push_back(fac+1);}
 while(tree.back().size()>1){
  auto& v=tree.back();vector<Z> w((v.size()+1)/2);
  #pragma omp parallel for schedule(dynamic)
  for(size_t j=0;j<w.size();++j){if(2*j+1<v.size())w[j]=v[2*j]*v[2*j+1];else w[j]=v[2*j];}
  tree.push_back(move(w));
 }
 Z G=gcdz(M,tree.back()[0]); M=0;
 cerr<<"distinct coverage gcd bits "<<mpz_sizeinbase(G.get_mpz_t(),2)<<"\n";
 vector<vector<uint32_t>> hits(chunks.size());
 #pragma omp parallel for schedule(dynamic)
 for(size_t c=0;c<chunks.size();++c){
  Z h=gcdz(G,chunks[c]); if(h==1)continue;
  for(size_t i=c*B;i<min((c+1)*B,primes.size()) && h!=1;++i){
   unsigned long p=primes[i];if(mpz_divisible_ui_p(h.get_mpz_t(),p)){hits[c].push_back(p);mpz_divexact_ui(h.get_mpz_t(),h.get_mpz_t(),p);}
  }
  assert(h==1);
 }
 vector<uint32_t> active;Z check=1;
 for(auto&v:hits)for(auto p:v){active.push_back(p);check*=p;}
 assert(check==G);cerr<<"distinct labels "<<active.size()<<"\n";
 vector<Z> par{G};
 for(int l=(int)tree.size()-2;l>=0;--l){
  vector<Z> g(tree[l].size());
  #pragma omp parallel for schedule(dynamic)
  for(size_t j=0;j<g.size();++j)g[j]=gcdz(par[j/2],tree[l][j]);
  par=move(g);
 }
 size_t total=0;
 for(size_t j=0;j<par.size();++j){
  for(auto p:active)if(mpz_divisible_ui_p(par[j].get_mpz_t(),p)){cout<<j+1<<" "<<p<<"\n";mpz_divexact_ui(par[j].get_mpz_t(),par[j].get_mpz_t(),p);++total;}
  assert(par[j]==1);
 }
 cerr<<"incidences "<<total<<"\n";
}
