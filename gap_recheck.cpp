// Direct ordinary division, including a primality check at q by trial division.
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <algorithm>
#include <tuple>
using Row=std::tuple<int,int,int>;
int main(){
    std::vector<Row> rows;
    char line[128];
    if(!fgets(line,sizeof(line),stdin)) return 1;
    int a,b,c;
    while(scanf("%d%d%d",&a,&b,&c)==3) rows.emplace_back(a,b,c);
    assert(rows.size()==15660);
    std::sort(rows.begin(),rows.end());
    assert(std::adjacent_find(rows.begin(),rows.end())==rows.end());
    #pragma omp parallel for schedule(dynamic)
    for(int i=0;i<int(rows.size());++i){
        auto [q,u,d]=rows[i];
        assert(1000<=q && q<=8388608 && (q%9==4 || q%9==7));
        assert(0<d && d<q && d%2==0 && u==q-d && u%4==3);
        assert(3*d+1<q && int64_t(d)*d>=q);
        for(int j=2;j*j<=q;j++)assert(q%j!=0);
        int64_t f=1;
        for(int j=2;j<=d;j++)f=f*j%q;
        assert(f==1);
    }
    printf("gap rows verified %zu\n",rows.size());
}
