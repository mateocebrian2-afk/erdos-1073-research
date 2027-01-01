/* Independent integer modular scan for comparison on moderate intervals. */
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
#include <omp.h>
using namespace std;
using U=uint64_t;
int main(int argc,char**argv){
    assert(argc==4);
    U X=stoull(argv[1]),Y=stoull(argv[2]),k=stoull(argv[3]);
    assert(X>=100&&X<Y&&Y<=(1ULL<<31)&&k>=1&&k<=4);
    U H=sqrt((long double)(k*k*Y));
    while((H+1)*(H+1)<=k*k*Y)++H;while(H*H>k*k*Y)--H;
    assert(X>H+2);
    U lo=X-H;
    vector<bool> prime(Y+1,true);prime[0]=prime[1]=false;
    for(U p=2;p*p<=Y;++p)if(prime[p])for(U j=p*p;j<=Y;j+=p)prime[j]=false;
    vector<pair<U,U>> all;
    #pragma omp parallel
    {
        vector<pair<U,U>> local;
        #pragma omp for schedule(dynamic,256)
        for(U p=lo;p<=Y;++p)if(prime[p]){
            U f=1;
            for(U e=1;e*e<=k*k*p && e+1<p;++e){
                f=(f*e)%p;
                if(f==(e%2?p-1:1))local.emplace_back(p-1-e,p);
            }
        }
        #pragma omp critical
        all.insert(all.end(),local.begin(),local.end());
    }
    map<U,vector<U>> groups;for(auto [n,p]:all)groups[n].push_back(p);
    map<pair<U,U>,set<U>> pairs;
    for(auto &[n,v]:groups){
        if(n+1>=lo&&n+1<=Y&&prime[n+1])v.push_back(n+1);
        sort(v.begin(),v.end());
        for(size_t i=0;i<v.size();++i)for(size_t j=i+1;j<v.size();++j)
            if(v[j]>X)pairs[{v[i],v[j]}].insert(n);
    }
    cout<<"p q n ep eq\n";
    for(auto &[t,ns]:pairs)for(U n:ns)cout<<t.first<<" "<<t.second<<" "<<n<<" "<<t.first-1-n<<" "<<t.second-1-n<<"\n";
    cerr<<"positive incidences "<<all.size()<<", groups "<<groups.size()<<", unique pairs "<<pairs.size()<<endl;
}
