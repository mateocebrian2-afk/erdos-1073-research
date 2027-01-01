const assert=require("node:assert/strict");
const primes=n=>{let a=[];for(let i=2;i<=n;i++)if(a.every(q=>q*q>i||i%q!==0))a.push(i);return a};
const gcd=(a,b)=>{while(b){[a,b]=[b,a%b]}return a};
function divs(L){let a=[[1,1,1,0]];for(let p of L)a=a.concat(a.map(([h,f,mu,k])=>[h*p,f*(p-1),-mu,k+1]));return a}
function value(mu,phi,L){let r=BigInt(mu),d=BigInt(phi),A=BigInt(L[0]-1);
  if(L.length===1)return [r*(A*r+d),d*d*(A+1n)];
  let B=BigInt(L[1]-1),ab=A*B;
  return [(A*r+d)*(B*r+d)*(ab*r-d),d**3n*(A+1n)*(B+1n)*(ab-1n)];
}
function check(h,f,mu,k,L){
 const [num,den]=value(mu,f,L);
 assert(den>0n);
 if(h===1){assert.equal(num,den);return}
 assert(num<=0n);
 if(L.length<=2||h===L[0]||h===L[1]||h===L[0]*L[1])assert.equal(num,0n);
 if(L.length===3){
   let A=BigInt(L[0]-1),B=BigInt(L[1]-1),C=BigInt(L[2]-1),ab=A*B;
   if(h===L[2])assert(-num*ab**2n*C<=2n*(ab+C)*den);
   else assert(-num*ab**2n<=16n*den);
 }
}
let cases=0,orders=0,coeffs=0,balancedCoeffCases=0,orbits=0,hits=0,gapChecks=0,largestOrder=0;
const P=primes(20).filter(p=>p>2);
for(let mask=1;mask<(1<<P.length);mask++){
 const L=P.filter((_,i)=>mask>>i&1),m=L.reduce((a,b)=>a*b,1);
 if(L.length>3||m>1000)continue;
 for(let [h,f,mu,k] of divs(L)){check(h,f,mu,k,L);orders++;}
 const phi=L.reduce((a,b)=>a*(b-1),1),ph=BigInt(phi),A=BigInt(L[0]-1);
 let C1=Array.from({length:m},(_,t)=>gcd(t,m)===1?1:0),C2=Array(m).fill(0),C3=Array(m).fill(0);
 for(let i=0;i<m;i++)if(C1[i])for(let j=0;j<m;j++)if(C1[j])C2[(i+j)%m]++;
 for(let i=0;i<m;i++)if(C2[i])for(let j=0;j<m;j++)if(C1[j])C3[(i+j)%m]+=C2[i];
 let sum=0n,denom;
 if(L.length===1)denom=ph**2n*(A+1n);
 else {let B=BigInt(L[1]-1);denom=ph**3n*(A+1n)*(B+1n)*(A*B-1n);}
 for(let t=0;t<m;t++){
   let w;
   if(L.length===1)w=A*BigInt(C2[t])+ph*BigInt(C1[t]);
   else{
     let B=BigInt(L[1]-1),ab=A*B;
     // Expansion of (Ax+1)(Bx+1)(ABx−1).
     w=ab**2n*BigInt(C3[t])+ab*(A+B-1n)*ph*BigInt(C2[t])
         +(ab-A-B)*ph**2n*BigInt(C1[t])-(t===0?ph**3n:0n);
     if(4n*BigInt(m)<=ab**2n){assert(w>0n);if(t===0)balancedCoeffCases++}
   }
   sum+=w;coeffs++;
 }
 assert.equal(sum,denom);cases++;
}
function powmod(a,n,q){let t=1;while(n){if(n%2)t=t*a%q;a=a*a%q;n=Math.floor(n/2)}return t}
const Q=primes(5000),set=new Set(Q);
for(let q of Q.filter(x=>x>7&&x%4===3)){
 const m=(q-1)/2,L=[];let rem=m,sq=true;
 for(let p of Q){if(p>rem)break;if(rem%p===0){L.push(p);rem/=p;if(rem%p===0){sq=false;break}}}
 if(!sq||rem!==1||L.length>3)continue;
 const D=divs(L).sort((a,b)=>a[0]-b[0]);let v=1;
 const f=[1];for(let n=1;n<q;n++)f.push(f[n-1]*n%q);
 const members=[],Lmax=L.at(-1),H=m-1;
 for(let k=1;k<m;k++){
  v=v*(2*k-1)%q*((q+1)/2)%q;
  if([1,q-1].includes(powmod(v,Lmax,q)))members.push(k);
  if(k%2===0||!set.has(m-k+1)||!set.has(m+k+1))continue;
  const [h,phi,mu,numFactors]=D.find(([h])=>[1,q-1].includes(powmod(v,h,q)));
  check(h,phi,mu,numFactors,L);
  const win=(f[m-k]===q-1)+(f[m+k]===q-1);
  assert.equal(win,h===1?1:0);
  if(win)hits++;
  if(L.length===3&&h===Lmax)largestOrder++;
  orbits++;
 }
 if(members.length>=2){
   const J=members.length-1,dd=Math.ceil(2*H/J),gaps=new Map();let short=0;
   for(let i=1;i<members.length;i++){
     let d=members[i]-members[i-1];
     if(d<=dd){short++;gaps.set(d,(gaps.get(d)||0)+1)}
   }
   assert(short*2>=J);
   for(let [d,n] of gaps)assert(n<=2*Lmax*d);
   assert(BigInt(J)**3n <=36n*BigInt(Lmax)*BigInt(H)**2n);
   gapChecks++;
 }
}
console.log(JSON.stringify({cases,orders,coeffs,balancedCoeffCases,orbits,hits,gapChecks,largestOrder},null,2));
