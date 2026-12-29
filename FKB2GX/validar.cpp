#include <bits/stdc++.h>
using namespace std;
using Z=uint64_t;
#ifdef NDEBUG
#error Se requieren las comprobaciones assert
#endif
bool primo(Z x){
 if(x<2)return false;
 for(Z d=2;d*d<=x;++d)if(x%d==0)return false;
 return true;
}
int main(){
 ifstream f("pares.tsv");
 string h;
 getline(f,h);
 assert(h=="p\tq");
 vector<pair<Z,Z>> datos;
 set<Z> prod;
 for(Z p,q;f>>p>>q;){
  assert(2<p&&p<(1u<<17)&&p<q&&q<(1u<<30));
  assert(primo(q)&&primo(p));
  assert(prod.insert(p*q).second);
  datos.emplace_back(p,q);
 }
 assert(f.eof()&&!datos.empty()&&is_sorted(datos.begin(),datos.end()));
 vector<Z> residuos(datos.size());
 #pragma omp parallel for schedule(dynamic,32)
 for(size_t i=0;i<datos.size();i++){
    auto [p,q]=datos[i];
    Z m=q*q,r=1;
    for(Z d=2;d<p;++d)r=(__uint128_t(r)*d)%m;
    // r+1 representa el factorial más uno, sin normalizar.
    assert((r+1)%q==0);
    residuos[i]=(r+1)/q%q;
 }
 ofstream g("testigos.tsv");
 g<<"p\tq\tF_div_q_mod_q\n";
 for(size_t i=0;i<datos.size();i++){
   auto [p,q]=datos[i];
   g<<p<<"\t"<<q<<"\t"<<residuos[i]<<"\n";
 }
 cout<<"Parejas verificadas "<<datos.size()<<"\n";
 cout<<"De valoracion 1 "<<datos.size()-count(residuos.begin(),residuos.end(),0)<<"\n";
 cout<<"Mayor producto "<<*prod.rbegin()<<"\n";
}
