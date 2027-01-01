#include <gmpxx.h>
#include <cassert>
#include <iostream>
using Z=mpz_class;
int main(int argc,char**argv){
 unsigned long K=argc>1?std::stoul(argv[1]):32768, H=argc>2?std::stoul(argv[2]):32;
 Z R=1;
 for(unsigned long k=1;k<=K;++k){
  R*=2*k-1;Z P=1,T=1;
  for(unsigned long h=1;h<=H;++h){
    P*=2*(k+h)-1;T*=2;if(h%2)continue;
    for(int s:{1,-1}){
      Z M=P-s*T,z,r,u,g,two=2;
      mpz_mod(r.get_mpz_t(),R.get_mpz_t(),M.get_mpz_t());
      mpz_powm_ui(u.get_mpz_t(),two.get_mpz_t(),k,M.get_mpz_t());
      z=r*r;if(k%2)z-=u*u;else z+=u*u;
      mpz_gcd(g.get_mpz_t(),z.get_mpz_t(),M.get_mpz_t());
      if(g>1)std::cout<<k<<" "<<h<<" "<<s<<" "<<g<<" "<<M<<"\n";
    }
  }
 }
}
