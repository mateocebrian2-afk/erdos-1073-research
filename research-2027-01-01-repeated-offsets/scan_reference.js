// Independent exact V8 reference; no restriction on candidate q.
let K=Number(process.argv[2]||32768), H=Number(process.argv[3]||32), R=1n,U=1n;
function gcd(a,b){while(b){let t=a%b;a=b;b=t;}return a<0n?-a:a;}
for(let k=1;k<=K;k++){
 R*=BigInt(2*k-1);U*=2n;let P=1n,t=1n;
 for(let h=1;h<=H;h++){
  P*=BigInt(2*(k+h)-1);t*=2n;if(h%2)continue;
  for(let sign of [1n,-1n]){
   let M=P-sign*t,r=R%M,u=U%M,z=(k%2?r*r-u*u:r*r+u*u)%M;
   let g=gcd(z,M);if(g>1n)console.log(k,h,String(sign),String(g),String(M));
  }
 }
}
