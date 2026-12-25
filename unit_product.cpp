// Direct product for the q=251431 regression test.
// Input is a stream of 0-based exponents a from the cubic residue class.
#include <cstdint>
#include <cstdio>
#include <vector>

using byte_t = unsigned char;
static void subtract(byte_t* __restrict dst, const byte_t* a, const byte_t* b, int n) {
    for (int i=0;i<n;++i) {
        int x = a[i] - b[i];
        dst[i] = byte_t(x<0 ? x+81 : x);
    }
}
int main() {
    constexpr int q=251431;
    std::vector<byte_t> f(q), next(q);
    f[0]=1;
    int a, count=0;
    while (std::scanf("%d",&a)==1) {
        if (a<=0 || a>=q) return 1;
        subtract(next.data(),f.data(),f.data()+q-a,a);
        subtract(next.data()+a,f.data()+a,f.data(),q-a);
        f.swap(next);
        ++count;
    }
    if (count!=(q-1)/3) return 2;
    return std::fwrite(f.data(),1,q,stdout)==q ? 0 : 3;
}
