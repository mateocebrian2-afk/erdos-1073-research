// Verify every successful witness by direct ordinary division at p and q.
#include <cstdint>
#include <cstdio>
#include <cassert>
#include <vector>
#include <tuple>
#include <algorithm>
using Hit=std::tuple<int,int,int,int,int>;
bool isprime(int p){
    for(int i=2;i*i<=p;++i)if(p%i==0)return false;
    return p>=2;
}
int main(){
    std::vector<Hit> a;
    int p,q,k,r,s;
    char line[128];
    if(!fgets(line,sizeof(line),stdin))return 1;
    while(scanf("%d%d%d%d%d",&q,&p,&k,&r,&s)==5){
        a.emplace_back(p,q,k,r,s);
    }
    assert(!a.empty());
    std::sort(a.begin(),a.end());
    assert(std::adjacent_find(a.begin(),a.end())==a.end());
    #pragma omp parallel for schedule(dynamic)
    for(int i=0;i<int(a.size());i++){
        auto [p,q,k,r,s]=a[i];
        assert(isprime(p) && isprime(q) && p%4==3 && (q%9==4 || q%9==7));
        assert(3*p>2*q+1 && p<q && (k==1 || k==2));
        int64_t x=1,y=1;
        for(int j=2;j<=(p-1)/k;++j){
            x=x*j%p;
            y=y*j%q;
        }
        assert(x==(p+s)%p);
        assert((y*y%q)*y%q==q-1);
        assert((y==q-1)==(r==0));
        if(r) assert((q-y<y-1)==(r==1));
    }
    printf("all scalar rows verified %zu\n",a.size());
}
