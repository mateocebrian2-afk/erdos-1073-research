#include <cassert>
#include <cstdint>
#include <iostream>
using U=uint64_t;
int main(){
 const U p=1046344171ULL,q=2092687127ULL,a=607,m=p-1-a,u=p*q;
 assert(m==1046343563ULL&&q==2*m+1&&u==2189670977063186717ULL);
 U r=1;
 for(U i=2;i<=m;++i)r=((__uint128_t)r*i)%u;
 assert(r==u-1);
 std::cout<<"largest added product "<<u<<" verified directly at "<<m<<"! modulo "<<u<<"\n";
}
