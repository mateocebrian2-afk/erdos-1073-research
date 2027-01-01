const assert=require("node:assert/strict");
const primes=n=>{let a=[];for(let i=2;i<=n;i++)if(a.every(q=>q*q>i||i%q!==0))a.push(i);return a};
const gcd=(a,b)=>{while(b){[a,b]=[b,a%b]}return a};
function divs(L){let a=[[1,1,1,0]];for(let p of L)a=a.concat(a.map(([h,f,mu,k])=>[h*p,f*(p-1),-mu,k+1]));return a}
function value(mu,phi,A,B){let r=BigInt(mu),d=BigInt(phi);return [r*(A*r-d)*(B*r+d),d**3n*(A-1n)*(B+1n)]}
let cases=0,orders=0,coeffs=0,negativeWeights=0,orbits=0,hits=0,maxTriple=0;
const P=primes(20).filter(p=>p>2);
for(let mask=1;mask<(1<<P.length);mask++){
 const L=P.filter((_,i)=>mask>>i&1),m=L.reduce((a,b)=>a*b,1);
 if(L.length>3||m>1000)continue;
 const A=BigInt((L[0]-1)**2),B=BigInt(L.at(-1)-1),phi=L.reduce((a,b)=>a*(b-1),1);
 for(let [h,f,mu,k] of divs(L)){
   let [num,den]=value(mu,f,A,B);assert(den>0n);
   if(h===1)assert.equal(num,den);
   else if(k<=2)assert(num<=0n);
   else {assert.equal(h,m);assert(num*BigInt(f)*0n===0n); // check exact upper r(r+a)b / D
     const d=BigInt(f);
     // bound numerator/den <= (A+d)/(d²*(A-1)*(B+1))
     assert(num<=d*(A+d));
   }
   orders++;
 }
 let C1=Array.from({length:m},(_,t)=>gcd(t,m)===1?1:0),C2=Array(m).fill(0),C3=Array(m).fill(0);
 for(let i=0;i<m;i++)if(C1[i])for(let j=0;j<m;j++)if(C1[j])C2[(i+j)%m]++;
 for(let i=0;i<m;i++)if(C2[i])for(let j=0;j<m;j++)if(C1[j])C3[(i+j)%m]+=C2[i];
 let sum=0n;const ph=BigInt(phi);
 for(let t=0;t<m;t++){
   for(let s of [1,2,3]){
     let p=1n;for(let ell of L){let e=BigInt(ell),c=t%ell===0?e-1n:-1n;
       let num=(e-1n)**BigInt(s)+(s%2===0?c:-c);assert.equal(num%e,0n);p*=num/e;
     }
     assert.equal(BigInt([null,C1,C2,C3][s][t]),p);coeffs++;
   }
   const w=A*B*BigInt(C3[t])+(A-B)*ph*BigInt(C2[t])-ph**2n*BigInt(C1[t]);
   if(w<0n)negativeWeights++;sum+=w;
 }
 assert.equal(sum,ph**3n*(A-1n)*(B+1n));cases++;
}
function powmod(a,n,q){let t=1;while(n){if(n%2)t=t*a%q;a=a*a%q;n=Math.floor(n/2)}return t}
const Q=primes(5000),set=new Set(Q);
for(let q of Q.filter(x=>x>7&&x%4===3)){
 const m=(q-1)/2,L=[];let rem=m,sq=true;
 for(let p of Q){if(p>rem)break;if(rem%p===0){L.push(p);rem/=p;if(rem%p===0){sq=false;break}}}
 if(!sq||rem!==1||L.length>3)continue;
 const A=BigInt((L[0]-1)**2),B=BigInt(L.at(-1)-1);
 const D=divs(L).sort((a,b)=>a[0]-b[0]);let v=1;
 const f=[1];for(let n=1;n<q;n++)f.push(f[n-1]*n%q);
 for(let k=1;k<m;k++){
  v=v*(2*k-1)%q*((q+1)/2)%q;
  if(k%2===0||!set.has(m-k+1)||!set.has(m+k+1))continue;
  const [h,phi,mu,numFactors]=D.find(([h])=>[1,q-1].includes(powmod(v,h,q)));
  const [num,den]=value(mu,phi,A,B);
  const win=(f[m-k]===q-1)+(f[m+k]===q-1);
  assert.equal(win,h===1?1:0);
  if(win){assert.equal(num,den);hits++}
  else if(numFactors<=2)assert(num<=0n);
  else {assert.equal(h,m);let d=BigInt(phi);assert(num<=d*(A+d));maxTriple++}
  orbits++;
 }
}
console.log(JSON.stringify({cases,orders,coeffs,negativeWeights,orbits,hits,tripleOrderOrbits:maxTriple},null,2));
