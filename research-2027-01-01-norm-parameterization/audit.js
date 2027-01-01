const assert=require("node:assert/strict");
const mod=(a,q)=>(a%q+q)%q;
const sign=(a,q)=>a===1n||a===q-1n;
const Q=1000000,H=256;
const comp=new Uint8Array(Q+1);comp[0]=comp[1]=1;for(let i=2;i*i<=Q;i++)if(!comp[i])for(let j=i*i;j<=Q;j+=i)comp[j]=1;
const bFor=new Uint16Array(Q+1);
for(let a=1;a*a<Q;a+=2)for(let b=2;a*a+b*b<=Q;b+=2){let q=a*a+b*b;if(!comp[q]){assert(!bFor[q]||bFor[q]===b);bFor[q]=b;}}
function fac(n,q){assert(n*q<Number.MAX_SAFE_INTEGER);let f=1;for(let i=1;i<=n;i++)f=f*i%q;return f}
const Dexact=[1n],Eexact=[1n],Kexact=[1n],Aexact=[1n],Bexact=[1n],Cexact=[1n];
for(let h=1;h<=H;h++){Dexact[h]=Dexact[h-1]*BigInt(4*h-3);Eexact[h]=Eexact[h-1]*BigInt(4*h-1);Kexact[h]=Kexact[h-1]*16n;Aexact[h]=Aexact[h-1]*BigInt(3*h-2);Bexact[h]=Bexact[h-1]*BigInt(3*h-1);Cexact[h]=Cexact[h-1]*27n}
let qcount=0,checks=0,roots=0,neg=0,pairs=[],other=[],exceptions=0,quarterNorms=0,quarterFullChecks=0,thirdChecks=0,thirdNorms=0;
for(let q=13;q<=Q;q+=4){
 if(comp[q])continue;let b=bFor[q];assert(b);qcount++;let m=(q-1)/4,D=1,E=1,K=1,t=2*b;let F=null;
 if(q<=3000){F=[1];for(let j=1;j<q;j++)F.push(F[j-1]*j%q)}
 for(let h=1;h<=Math.min(H,m-1);h++){
  D=D*(4*h-3)%q;E=E*(4*h-1)%q;K=K*16%q;
  for(let side of [-1,1]){
   let n=m+side*h,p=2*n+1;const lhs=side===-1?(t*(D*D%q))%q:(t*K)%q;const rhs=side===-1?K:E*E%q;
   const candidate=lhs===rhs||lhs+rhs===q;
   if(F){const f2=F[n]*F[n]%q;assert.equal(candidate,f2===1||f2===q-1);quarterFullChecks++}
   if(n%2!==1||p>Q||comp[p])continue;checks++;
   if(!candidate)continue;roots++;
   let U=side===-1?Dexact[h]**2n:Kexact[h],C=side===-1?Kexact[h]:Eexact[h]**2n,e=lhs===rhs?1n:-1n;
   let T=2n*BigInt(b)*U-e*C,qb=BigInt(q);assert.equal(T%qb,0n);
   let k=T/qb,a=BigInt(Math.floor(Math.sqrt(q-b*b)));assert.equal(a*a+BigInt(b)**2n,qb);
   if(k===0n){assert(side===-1&&h===1&&b===8);}
   else{assert.equal((k*a)**2n+(k*BigInt(b)-U)**2n,U**2n-k*e*C);assert.equal(((k*a)**2n+(k*BigInt(b)-U)**2n)-(U**2n-k*e*C),k*(k*qb-T));quarterNorms++}
   assert.equal(k%2n===0n,side===-1);if(side===-1)assert.equal(k%4n,0n);
   const fq=fac(n,q);assert(fq*fq%q===1||fq*fq%q===q-1);
   if(fq!==q-1)continue;neg++;
   const fp=fac(n,p);assert(fp===1||fp===p-1);
   if(fp===p-1){pairs.push({q,p,n,h,side,b,u:String(BigInt(p)*BigInt(q))});if(h===1)exceptions++;}
   else other.push({q,p,n,h,side,b});
  }
 }
}
for(let q=7;q<=12000;q+=6){
 if(comp[q])continue;let L=null,M=null;
 for(let j=1;27*j*j<=4*q;j++){let v=4*q-27*j*j,l=Math.floor(Math.sqrt(v));if(l*l===v){L=BigInt(l%3===1?l:-l);M=BigInt(j);break}}
 assert(L!==null);let qb=BigInt(q),m=(q-1)/3;let F=[1n];for(let j=1;j<q;j++)F.push(F[j-1]*BigInt(j)%qb);
 for(let h=1;h<=Math.min(24,m);h++)for(let side of [-1,1]){
  let U=side===-1?Aexact[h]**3n:Cexact[h],C=side===-1?Cexact[h]:Bexact[h]**3n;
  let lhs=mod(L*U,qb),rhs=mod(C,qb);let cand=lhs===rhs||lhs+rhs===qb;
  assert.equal(cand,sign(mod(F[m+side*h]**3n,qb),qb));thirdChecks++;
  if(!cand)continue;let e=lhs===rhs?1n:-1n,T=e*L*U-C;assert.equal(T%qb,0n);let k=T/qb;assert(k!==0n);
  let x=k*k*qb+k*C-2n*U**2n,y=k*U*M,N=4n*U**2n*(U**2n-k*C);
  assert.equal(x*x+27n*y*y,N);assert.equal((x+2n*U**2n-k*C)/(k*k),qb);thirdNorms++;
 }
}
assert.equal(qcount,39174);assert.equal(checks,1682251);assert.equal(roots,196);assert.equal(neg,32);assert.equal(pairs.length,17);
console.log(JSON.stringify({Q,H,qcount,checks,roots,neg,pairs,exceptions,quarterFullChecks,quarterNorms,thirdChecks,thirdNorms},null,2));
