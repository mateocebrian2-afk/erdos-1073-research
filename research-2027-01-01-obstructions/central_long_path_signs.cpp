/* Direct sign and positive-product checks on the longer extracted paths. */
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <map>
#include <set>
#include <array>
#include <string>
using namespace std;
using U=uint64_t;
bool prime(U p){if(p<2)return false;if(p%2==0)return p==2;
    for(U q=3;q*q<=p;q+=2)if(p%q==0)return false;return true;}
U factmod(U n,U r){U a=1;for(U i=1;i<=n;++i)a=a*i%r;return a;}
int main(){
    string header;getline(cin,header);assert(header=="X witness kind u v r k");
    map<pair<U,U>,vector<array<U,4>>> paths;U X,i,u,v,r,k;string kind;
    while(cin>>X>>i>>kind>>u>>v>>r>>k)paths[{X,i}].push_back({u,v,r,k});
    assert(cin.eof());
    for(const auto &[id,ws]:paths)if(ws.size()>2){
        cout<<"X="<<id.first<<" witness="<<id.second<<" edges="<<ws.size()<<"\n";
        map<U,vector<U>> neg;set<U> products;
        for(auto [u,v,r,k]:ws){
            assert(prime(r)&&u+v-1==r&&u-v==2*k&&u<r&&v<r);
            U fu=factmod(u-1,r),fv=factmod(v-1,r);
            assert((fu==1&&fv==r-1)||(fu==r-1&&fv==1));
            U p=fu==r-1?u:v;neg[p].push_back(r);
            cout<<"  "<<u<<" "<<v<<" label "<<r<<" negative "<<p<<"\n";
            if(prime(p)){
                assert(factmod(p-1,p)==p-1);
                products.insert(p*r);
                cout<<"    valid product "<<p<<"*"<<r<<"="<<p*r<<" witness "<<p-1<<"\n";
            }
        }
        for(const auto &[v,ls]:neg)if(!prime(v))
            for(size_t i=0;i<ls.size();++i)for(size_t j=i+1;j<ls.size();++j){
                assert(ls[i]!=ls[j]);products.insert(ls[i]*ls[j]);
                cout<<"    valid product "<<ls[i]<<"*"<<ls[j]<<"="<<ls[i]*ls[j]<<" witness "<<v-1<<"\n";
            }
        assert(!products.empty());
    }
}
