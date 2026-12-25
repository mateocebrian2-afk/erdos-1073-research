// Fixed-point certificates for two finite dyadic intervals.
// g++ -O3 -std=c++17 -fopenmp margin_check.cpp -lgmpxx -lgmp -o margin_check
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdio>
#include <cstdint>
#include <vector>
#include <gmpxx.h>
using namespace std;
using cpp_int = mpz_class;
cpp_int pow(cpp_int b,int n){cpp_int r;mpz_pow_ui(r.get_mpz_t(),b.get_mpz_t(),n);return r;}
using ll = long long;
const ll M=1000000000;
struct C {ll a,b;};
C mul(C x,C y){return {(x.a*y.a-x.b*y.b)/M,(x.a*y.b+x.b*y.a)/M};}
C wave(int t,int q){
    if(2*t>q)t-=q;
    // 6.283185307 < 2 pi < 6.283185308. Truncate toward zero.
    const ll u=(6283185307LL*t)/q;
    ll term=M,c=M,s=0;
    for(int i=1;i<=26;i++){
        term=ll((__int128(term)*u)/(M*i));
        switch(i%4){
          case 0:c+=term;break;
          case 1:s+=term;break;
          case 2:c-=term;break;
          case 3:s-=term;break;
        }
    }
    assert(abs(c)<=M+100 && abs(s)<=M+100);
    return {c,s};
}
// floor(num/(8*den*X^(1/128))) with a minimum of 1 in both finite models.
int width(int num,int den,int X){
    int w=1;
    auto power=[](cpp_int v){for(int i=0;i<7;i++)v*=v;return v;};
    while(power(8*den*(w+1))*X<=power(num))++w;
    return w;
}
struct Cell {ll v[2];};
struct Row {int q;vector<Cell> val;};
void test(int X){
    vector<bool> prime(2*X+1,true);
    prime[0]=prime[1]=false;
    for(int p=2;p*p<=2*X;p++)if(prime[p])
        for(int t=p*p;t<=2*X;t+=p)prime[t]=false;
    vector<Row> rows;
    int pairs=0,hits=0;
    ll base=0;
    for(int q=X+1;q<=2*X;q++)if(prime[q]){
        const int j=31-__builtin_clz(q);
        vector<C> tab;
        for(int i=0;i<q;i++)tab.push_back(wave(i,q));
        Row row{q,vector<Cell>(q)};
        int f=1;
        for(int d=2;d*d<q;d+=2){
            f=ll(f)*(d-1)*d%q;
            if(d*d*j*j*j*j<q || !prime[q-d])continue;
            ++pairs;hits+=(f==1);
            base+=M/q;
            for(int model=0;model<2;model++){
                const int m=model?q/(d+1):d+1;
                const int h=width(m,1,X),k=width(q,m,X);
                const int first=m/4+1+m*(q/(4*m)+1);
                const int last=first+(model+1)*(h-1+m*(k-1));
                assert(first>0 && last<q && (model+1)*(h-1)<m);
                for(int b=1,s=0;b<q;b++){
                    s+=f-1;if(s>=q)s-=q;
                    auto box=[&](int step,int len){
                        C z{0,0};
                        for(int i=0,t=0;i<len;i++){
                            z.a+=tab[t].a;z.b+=tab[t].b;
                            t+=step;if(t>=q)t-=q;
                        }
                        return C{z.a/len,z.b/len};
                    };
                    C z=mul(box(s,h),box(m*s%q,k));
                    if(model)z=mul(z,z);
                    row.val[b].v[model]+=mul(tab[first*s%q],z).a;
                }
            }
        }
        rows.push_back(move(row));
    }
    // b=0 in each table has been set to zero (subtract n_q).
    const int end=4*X*X,chunk=1<<13;
    assert(pairs<5000 && 2*X<=8192);
    // A total error strictly below 0.01 for the two real sums.
    const ll error=M/100;
    ll allowed=0,oldLow=0,oldHigh=0,newLow=0,newHigh=0,posLo=0,posHi=0;
    // Rational enclosures for D^(.99) and D^(.55), in hundredths.
    const ll lower0=(X==2048?4356:6139)*M/100;
    const ll lower1=(X==2048?813:984)*M/100;
    auto check=[&](ll a,int p,int r){
        const ll y=a/(M/100);
        assert(pow(cpp_int(long(y)),r)<pow(cpp_int(100),r)*pow(cpp_int(X),p));
        assert(pow(cpp_int(long(y+1)),r)>pow(cpp_int(100),r)*pow(cpp_int(X),p));
    };
    check(lower0,99,200);check(lower1,11,40);
    #pragma omp parallel for reduction(+:allowed,oldLow,oldHigh,newLow,newHigh,posLo,posHi)
    for(int start=1;start<=end;start+=chunk){
        const int n=min(end+1-start,chunk);
        vector<Cell> sum(n,Cell{{base,base}});
        vector<unsigned char> ok(n,1);
        for(const Row& row:rows){
            int q=row.q,t=start%q;
            for(int a=0;a<n;){
                if(t==0)ok[a]=0;
                int len=min(q-t,n-a);
                for(int i=0;i<len;i++){
                    sum[a+i].v[0]+=row.val[t+i].v[0];
                    sum[a+i].v[1]+=row.val[t+i].v[1];
                }
                a+=len;t=0;
            }

        }
        for(int i=0;i<n;i++)if(ok[i]){
            ++allowed;
            posLo+=sum[i].v[1]>error;
            posHi+=sum[i].v[1]>-error;
            oldLow+=sum[i].v[0]-error>=lower0+M/100;
            oldHigh+=sum[i].v[0]+error>=lower0;
            newLow+=sum[i].v[1]-error>=lower1+M/100;
            newHigh+=sum[i].v[1]+error>=lower1;
        }
    }
    printf("X=%d inputs=%d hits=%d eligible b=%lld / %d\n",X,pairs,hits,allowed,end);
    printf("old margin count in [%lld, %lld], transposed in [%lld, %lld]\n",oldLow,oldHigh,newLow,newHigh);
    printf("transposed strictly above -U in [%lld, %lld]\n",posLo,posHi);
    ll expected=end;
    for(size_t i=0;i<rows.size();i++){
        expected-=end/rows[i].q;
        for(size_t j=0;j<i;j++)expected+=end/(rows[i].q*rows[j].q);
    }
    assert(expected==allowed);
    auto enough=[&](ll n){return pow(cpp_int(long(n)),80)>=pow(cpp_int(X),159);};
    assert(!enough(oldHigh) && enough(posLo));
    if(enough(newLow))puts("transposed finite count passes");
    else{assert(!enough(newHigh));puts("transposed finite count falls short");}
}
int main(){test(2048);test(4096);}
