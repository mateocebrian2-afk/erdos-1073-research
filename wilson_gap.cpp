// Pre-sieve q for speed. Primality of q is automatic in the gap range.
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cassert>
#include <vector>
int main(int argc,char **argv){
    int bound=argc>1?atoi(argv[1]):1048576;
    assert(1000<=bound && bound<=(1<<21));
    std::vector<char> prime(bound+1,1);
    for(int q=2;q*q<=bound;q++) if(prime[q])
        for(int i=q*q;i<=bound;i+=q)prime[i]=0;
    puts("q u d");
    for(int q=1000;q<=bound;q++) if(prime[q] && (q%9==4 || q%9==7)){
        int64_t f=1;
        for(int64_t d=2;3*d+1<q;d+=2){
            f=f*(d-1)*d%q;
            if(f==1 && d*d>=q && (q-d)%4==3)
                printf("%d %d %d\n",q,int(q-d),int(d));
        }
    }
}
