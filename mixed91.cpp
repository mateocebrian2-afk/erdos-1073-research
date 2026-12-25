// Ternary Fourier sums in Z[omega]. This checker is sized for the finite table.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
#include <cassert>
using namespace std;

struct Z {
    int a, b;
    Z operator+(Z x) const { return {a+x.a, b+x.b}; }
    Z rotate() const { return {-b, a-b}; }
    int twice_real() const { return 2*a-b; }
};
const Z root[3] = {{1,0},{0,1},{-1,-1}};

void transform(vector<Z>& x) {
    const int n=x.size();
    for (int h=1; h<n; h*=3) {
        for (int j=0; j<n; j+=3*h) {
            for (int i=j; i<j+h; ++i) {
                Z a=x[i], b=x[i+h], c=x[i+2*h];
                x[i]=a+b+c;
                x[i+h]=a+b.rotate()+c.rotate().rotate();
                x[i+2*h]=a+b.rotate().rotate()+c.rotate();
            }
        }
    }
}

int main() {
    int m,r;
    if (!(cin>>m>>r) || m<5 || m>5000 || r<2 || r>15) return 1;
    int n=1;
    for (int j=0;j<r;j++) n*=3;
    int w=m-4;
    vector<int> y(m), offset(m);
    vector<vector<int>> tags(m,vector<int>(r));
    for (int i=0;i<m;i++) {
        if (!(cin>>y[i]>>offset[i])) return 2;
        for (int& v:tags[i]) if (!(cin>>v) || v<0 || v>2) return 3;
        assert(0<=y[i] && y[i]<3 && 0<=offset[i] && offset[i]<3);
    }
    vector<int> ep(n,5*w), em(n,5*w);
    vector<Z> plus(n), minus(n);
    int64_t total=0;
    for (int k=1;k<=4;k++) {
        for (int a=0;a<5-k;a++) {
            fill(plus.begin(),plus.end(),Z{0,0});
            fill(minus.begin(),minus.end(),Z{0,0});
            int d=0;
            for (int i=a;i<a+w;i++) {
                int f=0, g=0;
                for (int j=0;j<r;j++) {
                    int u=tags[i+k][j]-tags[i][j];
                    f=3*f+(3+u)%3;
                    g=3*g+(3-u)%3;
                }
                int t=y[i+k]-y[i], b=offset[i+k]-offset[i];
                plus[f]=plus[f]+root[(6+t+b)%3];
                minus[g]=minus[g]+root[(6+t-b)%3];
                d+=(t!=0);
            }
            transform(plus);
            transform(minus);
            int64_t ss=0, s1=0, s2=0, c=0;
            for (int j=0;j<n;j++) {
                int x=plus[j].twice_real(), z=minus[j].twice_real();
                ep[j]+=x;
                em[j]+=z;
                assert((x+w)%3==0 && (z+w)%3==0);
                int diff=(x-z)/3;
                ss+=int64_t(diff)*diff;
                s1+=int64_t(x)*x;
                s2+=int64_t(z)*z;
                c+=int64_t(x)*z;
            }
            assert(s1==2LL*w*n && s2==s1 && ss*3==2LL*n*d);
            assert(c==int64_t(n)*(2*w-3*d));
            cout<<"lag "<<k<<" start "<<a<<" squared differences "<<ss
                <<" mixed x4 / N "<<c/n<<" D "<<d<<"\n";
            total+=ss;
        }
    }
    auto p=minmax_element(ep.begin(),ep.end());
    auto q=minmax_element(em.begin(),em.end());
    cout<<"N "<<n<<" W "<<w<<" sum squares "<<total<<" E "
        <<25*w-9*total/(2*n)<<"\n";
    cout<<"plus min max "<<*p.first<<" "<<*p.second<<" minus min max "
        <<*q.first<<" "<<*q.second<<" threshold "<<7*w<<"\n";
    return 0;
}
