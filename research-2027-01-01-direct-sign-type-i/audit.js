const assert=require("node:assert/strict");
const primes=n=>{let a=[];for(let i=2;i<=n;i++)if(a.every(q=>q*q>i||i%q!==0))a.push(i);return a};
const gcd=(a,b)=>{while(b){[a,b]=[b,a%b]}return a};
function divs(L){let a=[[1,1,1,0]];for(let p of L)a=a.concat(a.map(([h,f,mu,k])=>[h*p,f*(p-1),-mu,k+1]));return a}
function value(mu,phi,L){let r=BigInt(mu),d=BigInt(phi),A=BigInt(L[0]-1);
  if(L.length===1)return [A*r+d,d*(A+1n)];
  let B=BigInt(L[1]-1),ab=A*B;
  return [ab**2n*r*r+ab*(A+B)*r*d-(A+B+1n)*d*d,BigInt(L[0]*L[1])*(ab-1n)*d*d];
}
function powmod(a,n,q){let t=1;while(n){if(n%2)t=t*a%q;a=a*a%q;n=Math.floor(n/2)}return t}
function factors(m,P){let L=[],rem=m;for(let p of P){if(p>rem)break;if(rem%p===0){L.push(p);rem/=p;if(rem%p===0)return null}}return rem===1&&L.length<=2?L:null}
const P=primes(3000);let qcases=0,vchecks=0,wchecks=0,pairs=0,hits=0,neg=0,ratios=0;
for(let q of P.filter(x=>x>7&&x%4===3)){
 const m=(q-1)/2,L=factors(m,P);if(!L)continue;
 const D=divs(L).sort((a,b)=>a[0]-b[0]),ph=L.reduce((a,b)=>a*(b-1),1),phi=BigInt(ph);
 const A=BigInt(L[0]-1);
 if(q<=1000){
   let C1=Array.from({length:m},(_,t)=>gcd(t,m)===1?1:0),C2=Array(m).fill(0);
   for(let i=0;i<m;i++)if(C1[i])for(let j=0;j<m;j++)if(C1[j])C2[(i+j)%m]++;
   const Wfull=Array(2*m).fill(0n);
   let den=L.length===1?phi*(A+1n):BigInt(m)*(phi-1n)*phi**2n;
   for(let t=0;t<m;t++){
     let w;
     if(L.length===1)w=A*BigInt(C1[t])+(t===0?phi:0n);
     else{let B=BigInt(L[1]-1),ab=A*B;
       w=ab**2n*BigInt(C2[t])+ab*(A+B)*phi*BigInt(C1[t])-(t===0?(A+B+1n)*phi**2n:0n);}
     assert(w>0n);
     Wfull[(2*t)%(2*m)]=w;Wfull[(2*t+m)%(2*m)]=w;wchecks+=2;
   }
   assert.equal(Wfull.reduce((a,b)=>a+b,0n),2n*den);
 }
 function check(v){
   const [h,ff,mu,numFactors]=D.find(([h])=>[1,q-1].includes(powmod(v,h,q)));
   let [num,den]=value(mu,ff,L);
   const sign=powmod(v,m,q);assert(sign===1||sign===q-1);
   if(sign===q-1)num=0n;
   if(v===1)assert.equal(num,den);else assert(num<=0n);
   if(num<0n){assert(L.length===2&&numFactors===1);assert.equal(num*(phi-1n),-den)}
   return num<0n;
 }
 if(q<=1000)for(let v=1;v<q;v++){check(v);vchecks++}
 const f=[1];for(let n=1;n<q;n++)f.push(f[n-1]*n%q);
 for(let p of P){if(p>=q)break;if(p<q/3)continue;
   let v=q-f[p-1],z=check(v);
   pairs++;if(v===1)hits++;if(z)neg++;
 }
 for(let d=1;d<=9;d++)for(let h=1;h<=5;h++)for(let t=1;t<=9;t++){
   let n=d*t-1,nn=d*(t+h)-1;if(nn>=q)continue;
   let prod=1;for(let j=0;j<d*h;j++)prod=prod*(d*t+j)%q;
   assert.equal(f[n]*prod%q,f[nn]);
   assert.equal(new Set(Array.from({length:d*h},(_,j)=>(q-j*powmod(d,q-2,q)%q)%q)).size,d*h);
   ratios++;
 }
 qcases++;
}

let bilinearChecks=0;
for(let q of P.filter(x=>x>=31&&x<=131)){
 const f=[1];for(let n=1;n<q;n++)f.push(f[n-1]*n%q);
 for(let t1=1;t1<=7;t1++)for(let t2=t1+1;t2<=8;t2++)for(let h=1;h<=4;h++){
   if(h*t2>=q)continue;
   const roots=t=>new Set(Array.from({length:h*t},(_,j)=>(q-j*powmod(t,q-2,q)%q)%q));
   const R1=roots(t1),R2=roots(t2);
   assert.equal(R1.size,h*t1);assert.equal(R2.size,h*t2);
   assert([...R2].some(x=>!R1.has(x)));
   for(let d=1;d<=7;d++){
     if((d+h)*t2-1>=q)continue;
     let B1=1,B2=1;for(let j=0;j<h*t1;j++)B1=B1*(d*t1+j)%q;
     for(let j=0;j<h*t2;j++)B2=B2*(d*t2+j)%q;
     let lhs=f[(d+h)*t1-1]*powmod(f[(d+h)*t2-1],q-2,q)%q;
     lhs=lhs*f[d*t2-1]%q*powmod(f[d*t1-1],q-2,q)%q;
     assert.equal(lhs,B1*powmod(B2,q-2,q)%q);bilinearChecks++;
   }
 }
}
console.log(JSON.stringify({qcases,vchecks,wchecks,pairs,hits,neg,ratios,bilinearChecks},null,2));
