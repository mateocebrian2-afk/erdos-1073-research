// Rebuild the integer columns with ordinary division and inverse recurrence.
#include <cstdint>
#include <cstdio>
#include <cassert>
#include <vector>
#include <algorithm>
#include <cmath>
struct Row{int q,k,b,n,h,x,y;};
int main(){
    char s[400];
    if(!fgets(s,sizeof(s),stdin))return 1;
    std::vector<Row>a;
    Row r;
    while(fgets(s,sizeof(s),stdin)){
        assert(sscanf(s,"%d%d%d%d%d%d%d",&r.q,&r.k,&r.b,&r.n,&r.h,&r.x,&r.y)==7);
        a.push_back(r);
    }
    const int N=1048576;
    std::vector<int> lp(N+1),pr;
    for(int i=2;i<=N;i++){
        if(!lp[i]){lp[i]=i;pr.push_back(i);}
        for(int p:pr){
            if(p>lp[i]||int64_t(i)*p>N)break;
            lp[i*p]=p;
        }
    }
    int t=0;
    for(int p:pr)if(p>=1000 && (p%9==4 || p%9==7)){
        assert(t<int(a.size()) && a[t].q==p);
        ++t;
    }
    assert(t==27278 && t==int(a.size()));
    #pragma omp parallel for schedule(dynamic)
    for(int i=0;i<t;i++){
        auto [q,k,b,n,h,x,y]=a[i];
        assert(k==int(std::sqrt(q)/4));
        assert(b==*std::upper_bound(pr.begin(),pr.end(),k));
        auto tent=[=](int64_t z){
            int w=int(z*b%q)-b;
            return std::max(0,k-std::min(std::abs(w),q-std::abs(w)));
        };
        // At even d, 1/d! = -(p-1)! mod q for p=q-d.
        // Generate inverses of all j up to q/3 by Euclidean recursion.
        std::vector<int> inv(q/3+1);
        inv[1]=1;
        int64_t f=1,g=1;
        for(int d=2;d<=(q-2)/3;d++){
            inv[d]=q-int64_t(q/d)*inv[q%d]%q;
            f=f*d%q;
            g=g*inv[d]%q;
            int p=q-d;
            if(d%2 || int64_t(d)*d<q || p%4!=3 || lp[p]!=p)continue;
            assert(f*g%q==1);
            --n; h-=g==1; x-=tent(f); y-=tent(g);
        }
        assert(!n && !h && !x && !y);
    }
    printf("all %d prime moduli verified\n",t);
}
