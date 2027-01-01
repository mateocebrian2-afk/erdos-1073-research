const assert=require("node:assert/strict");
const primes=n=>{let a=[];for(let i=2;i<=n;i++)if(a.every(q=>q*q>i||i%q!==0))a.push(i);return a};
const gcd=(a,b)=>{while(b){[a,b]=[b,a%b]}return a};
function divs(L){let a=[[1,1,1,0]];for(let p of L)a=a.concat(a.map(([h,f,mu,k])=>[h*p,f*(p-1),-mu,k+1]));return a}
function value(mu,phi,L){let r=BigInt(mu),d=BigInt(phi),A=BigInt(L[0]-1);
  if(L.length===1)return [A*r+d,d*(A+1n)];
  let B=BigInt(L[1]-1),ab=A*B;
  return [ab**2n*r*r+ab*(A+B)*r*d-(A+B+1n)*d*d,BigInt(L[0]*L[1])*(ab-1n)*d*d];
}
function check(h,f,mu,k,L){
 const [num,den]=value(mu,f,L);
 assert(den>0n);
 if(h===1){assert.equal(num,den);return}
 assert(num<=0n);
 if(L.length===1||k===2)assert.equal(num,0n);
 else {let ab=BigInt((L[0]-1)*(L[1]-1));assert.equal(num*(ab-1n),-den)}
}
let cases=0,orders=0,coeffs=0,orbits=0,hits=0,negative=0,subgroupChecks=0;
const P=primes(60).filter(p=>p>2);
for(let i=0;i<P.length;i++)for(let j=i;j<P.length;j++){
 const L=i===j?[P[i]]:[P[i],P[j]],m=L.reduce((a,b)=>a*b,1);
 if(m>1200)continue;
 for(let [h,f,mu,k] of divs(L)){check(h,f,mu,k,L);orders++;}
 const phi=L.reduce((a,b)=>a*(b-1),1),ph=BigInt(phi),A=BigInt(L[0]-1);
 let C1=Array.from({length:m},(_,t)=>gcd(t,m)===1?1:0),C2=Array(m).fill(0);
 for(let i=0;i<m;i++)if(C1[i])for(let j=0;j<m;j++)if(C1[j])C2[(i+j)%m]++;
 let sum=0n,denom;
 if(L.length===1)denom=ph*(A+1n);
 else {let B=BigInt(L[1]-1);denom=BigInt(m)*(A*B-1n)*ph**2n;}
 for(let t=0;t<m;t++){
   let w;
   if(L.length===1)w=A*BigInt(C1[t])+(t===0?ph:0n);
   else{
     let B=BigInt(L[1]-1),ab=A*B;
     w=ab**2n*BigInt(C2[t])+ab*(A+B)*ph*BigInt(C1[t])
       -(t===0?(A+B+1n)*ph**2n:0n);
   }
   assert(w>0n);sum+=w;coeffs++;
 }
 assert.equal(sum,denom);cases++;
}
function powmod(a,n,q){let t=1;while(n){if(n%2)t=t*a%q;a=a*a%q;n=Math.floor(n/2)}return t}
const Q=primes(5000),set=new Set(Q);
for(let q of Q.filter(x=>x>7&&x%4===3)){
 const m=(q-1)/2,L=[];let rem=m,sq=true;
 for(let p of Q){if(p>rem)break;if(rem%p===0){L.push(p);rem/=p;if(rem%p===0){sq=false;break}}}
 if(!sq||rem!==1||L.length>2)continue;
 const D=divs(L).sort((a,b)=>a[0]-b[0]);let v=1;
 const f=[1];for(let n=1;n<q;n++)f.push(f[n-1]*n%q);
 let pCount=0,nCount=0,scaledV=0n;const phi=L.reduce((a,b)=>a*(b-1),1),scale=L.length===2?BigInt(phi-1):1n;
 for(let k=1;k<m;k++){
  v=v*(2*k-1)%q*((q+1)/2)%q;
  if(k%2===0||!set.has(m-k+1)||!set.has(m+k+1))continue;
  const [h,phiH,mu,numFactors]=D.find(([h])=>[1,q-1].includes(powmod(v,h,q)));
  check(h,phiH,mu,numFactors,L);
  const win=(f[m-k]===q-1)+(f[m+k]===q-1);
  assert.equal(win,h===1?1:0);
  const [num,den]=value(mu,phiH,L);
  assert.equal(num*scale%den,0n);scaledV+=num*scale/den;
  if(win){hits++;pCount++}
  else if(num<0n){negative++;nCount++;
    assert(L.length===2&&numFactors===1);
    assert([1,q-1].includes(powmod(v,h,q)));subgroupChecks++;
  }
  orbits++;
 }
 assert.equal(BigInt(pCount)*scale-scaledV,BigInt(nCount));
}
console.log(JSON.stringify({cases,orders,coeffs,orbits,hits,negative,subgroupChecks},null,2));
