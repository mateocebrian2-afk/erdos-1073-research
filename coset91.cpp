// Coefficients of prod_{a in C0} (1-X^a) in (Z/91)[X]/(X^q-1).
// Input q, m and the m canonical representatives of C0, one case per process.
#include <cstdint>
#include <cstdio>
#include <vector>
using Byte = std::uint8_t;
static void sub91(Byte* __restrict dst, const Byte* a, const Byte* b, int n) {
    for (int j=0; j<n; ++j) {
        int d = a[j]-b[j];
        dst[j] = static_cast<Byte>(d < 0 ? d+91 : d);
    }
}
int main() {
    int q, m;
    if (std::scanf("%d%d", &q, &m)!=2 || q<7 || m!=(q-1)/3) return 1;
    std::vector<Byte> f(q), next(q);
    f[0]=1;
    for (int i=0; i<m; ++i) {
        int a;
        if (std::scanf("%d",&a)!=1 || a<=0 || a>=q) return 2;
        sub91(next.data(),f.data(),f.data()+q-a,a);
        sub91(next.data()+a,f.data()+a,f.data(),q-a);
        f.swap(next);
    }
    return std::fwrite(f.data(),1,q,stdout)==static_cast<std::size_t>(q) ? 0 : 3;
}
