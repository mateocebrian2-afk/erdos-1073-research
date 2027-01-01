const assert=require("node:assert/strict");
const primes=n=>{let a=[];for(let i=2;i<=n;i++)if(a.every(q=>q*q>i||i%q!==0))a.push(i);return a};
function strip(start,l){let s=1n;for(let i=0;i<l;i++)s*=BigInt(start+i);return s}
let boxes=0,rectangles=0,orientationChecks=0,modularChecks=0,traceChecks=0,last;
for(let X of [64,100,196,400,625]){
 const Q=primes(2*X).filter(q=>q>X);
 const f=Q.map(q=>{let a=[1];for(let n=1;n<X;n++)a.push(a[n-1]*n%q);return a});
 const D=Math.floor(Math.sqrt(X)/2),M=Math.floor(X/(2*D));
 const U=Math.max(2,Math.ceil(D/Math.sqrt(Math.min(D,M)))),V=Math.max(2,Math.ceil(M/Math.sqrt(Math.min(D,M))));
 for(let ds=D;ds<2*D;ds+=U)for(let ts=M;ts<2*M;ts+=V){
  let A=Array.from({length:Math.min(U,2*D-ds)},(_,j)=>ds+j),B=Array.from({length:Math.min(V,2*M-ts)},(_,j)=>ts+j);
  let u=A.length,v=B.length;boxes++;
  for(let mode of ["full","masked"]){
   let mask=(a,b)=>a*b<=X&&(mode==="full"||a*b>X/2);
   let count=0n;
   for(let a of A)for(let b of A)for(let c of B)for(let d of B){
     if(!mask(a,c)||!mask(a,d)||!mask(b,c)||!mask(b,d))continue;
     if(a===b||c===d){count+=BigInt(Q.length);continue}
     let d1=Math.min(a,b),d2=Math.max(a,b),t1=Math.min(c,d),t2=Math.max(c,d);
     let N1=strip(d1*t2,(d2-d1)*t2),D1=strip(d1*t1,(d2-d1)*t1);
     let N2=strip(t1*d2,(t2-t1)*d2),D2=strip(t1*d1,(t2-t1)*d1);
     assert(N1>D1&&N2>D2);
     assert.equal(N1*D2,N2*D1);
     orientationChecks++;
     let hits=0;
     for(let i=0;i<Q.length;i++){
       let q=BigInt(Q[i]),hit=(N1-D1)%q===0n;
       let g=f[i],p=Q[i];
       let direct=g[d1*t1-1]*g[d2*t2-1]%p===g[d1*t2-1]*g[d2*t1-1]%p;
       assert.equal(hit,direct);modularChecks++;
       if(hit)hits++;
     }
     assert(hits<=Math.min((d2-d1)*t2,(t2-t1)*d2));count+=BigInt(hits);rectangles++;
   }
   const rootCap=Math.min(Q.length,2*u*M,2*v*D);
   let bound=BigInt(Q.length*u*v*(u+v))+BigInt(u*u*v*v*rootCap);
   assert(count<=bound);traceChecks++;last={X,u,v,mode,traceNumerator:String(count),bound:String(bound)};
  }
 }
}
console.log(JSON.stringify({boxes,rectangles,orientationChecks,modularChecks,traceChecks,last},null,2));
