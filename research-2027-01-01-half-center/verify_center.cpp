#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
#include <set>
#include <tuple>
#include <algorithm>
#include <omp.h>
using namespace std;
using U=uint64_t;
struct Hit {U q,k,a,b; int pa,pb;};
bool prime(U p){if(p<2)return false;for(U i=2;i*i<=p;++i)if(p%i==0)return false;return true;}
int main(int argc,char**argv){
 assert(argc==3);
 ifstream f(argv[1]);assert(f);
 vector<Hit> v;Hit h;
 while(f>>h.q>>h.k>>h.a>>h.b>>h.pa>>h.pb)v.push_back(h);
 assert(f.eof()&&!v.empty());
 vector<pair<U,U>> output(v.size(),{0,0});
 set<pair<U,U>> unique;
 for(auto h:v)assert(unique.insert({h.q,h.k}).second);
 U both=0,one=0,sign_fail=0;
 #pragma omp parallel for reduction(+:both,one,sign_fail)
 for(size_t j=0;j<v.size();++j){
  auto h=v[j]; U q=h.q,k=h.k,m=(q-1)/2;
  assert(prime(q)&&h.pa==prime(h.a)&&h.pb==prime(h.b)&&q>2*k+1&&k*k<=4*q);
  assert(q%4==(k%2?3:1)&&h.a==m-k+1&&h.b==m+k+1);
  U r=1,t=1;
  for(U i=1;i<=k;++i){r=r*(2*i-1)%q;t=t*2%q;}
  U rs=r*r%q,ts=t*t%q;
  assert(k%2?rs==ts:(rs+ts)%q==0);
  if(!h.pa&&!h.pb)continue; ++one;if(h.pa&&h.pb)++both;
  // No reflection or double factorial for selecting the sign: direct factorials.
  U z=1,za=0,zb=0;
  for(U i=1;i<=h.b-1;++i){z=z*i%q;if(i==h.a-1)za=z;}
  zb=z;
  assert((za==1&&zb==q-1)||(za==q-1&&zb==1));
  if(za==q-1&&h.pa)output[j]={h.a,q};
  else if(zb==q-1&&h.pb)output[j]={h.b,q};
  else ++sign_fail;
  if(h.pa&&h.pb)assert(output[j].first>0);
 }
 set<pair<U,U>> pairs;
 for(auto x:output)if(x.first)assert(pairs.insert(x).second);
 set<pair<U,U>> small;
 for(auto [p,q]:pairs){cout<<p<<" "<<q<<" "<<p*q<<"\n";if(p<=32768&&q<=65536)small.insert({p,q});}
 // The earlier exact quotient scan is complete for all p<=32768 and q<=5931641.
 ifstream old(argv[2]);assert(old); U p,q,d;set<pair<U,U>> reference;
 while(old>>p>>q>>d){
  if(q<=p||q>65536||p>32768)continue;
  U m=(q-1)/2,n=p-1,k=n>m?n-m:m-n;
  if(k>0&&q>2*k+1&&k*k<=4*q&&(m+k)%2==0)reference.insert({p,q});
 }
 assert(small==reference);
 cerr<<"norm incidences "<<v.size()<<" at least one anchor "<<one
     <<" both anchors "<<both<<" actual pairs "<<pairs.size()
     <<" wrong sign for sole prime "<<sign_fail<<" old overlap "<<small.size()<<"\n";
}
