const assert = require("node:assert/strict");
const primes = n => {const a=[]; for(let p=2;p<=n;p++)if(a.every(r=>r*r>p||p%r!==0))a.push(p);return a};
const abs=x=>x<0n?-x:x;
const mod=(x,q)=>(x%q+q)%q;
const isSign=(x,q)=>x===1n||x===q-1n;
let third=0,quarter=0,congruences=0,windows=0,thirdHits=0,quarterHits=0,exceptional=[];
for(const p of primes(12000)){
 if(p<5)continue;
 const q=BigInt(p), fact=[1n]; for(let j=1;j<p;j++)fact.push(fact[j-1]*BigInt(j)%q);
 if(p%3===1){
  let L=null;
  for(let M=1;27*M*M<=4*p;M++){const t=4*p-27*M*M,l=Math.floor(Math.sqrt(t));if(l*l===t){L=BigInt(l%3===1?l:-l);break}}
  assert.notEqual(L,null);assert.equal(mod(L,3n),1n); const m=(p-1)/3; 
  assert.equal(mod(L*fact[m]**3n,q),1n);third++;
  if(isSign(mod(fact[m]**3n,q),q)){assert.equal(L,1n);assert.equal(mod(fact[m]**3n,q),1n);}
  let A=1n,B=1n,C=1n;
  for(let h=1;h<=Math.min(m,12);h++){
   A*=BigInt(3*h-2);B*=BigInt(3*h-1);C*=27n;
   const lower=mod(fact[m-h]**3n,q),upper=mod(fact[m+h]**3n,q);
   if(isSign(lower,q)){const e=lower===1n?1n:-1n;assert.equal(mod(e*(-1n)**BigInt(h)*L*A**3n-C,q),0n);thirdHits++;}
   if(isSign(upper,q)){const e=upper===1n?1n:-1n;assert.equal(mod(e*L*C-B**3n,q),0n);thirdHits++;}
   congruences+=2;
   if(abs(L)*A**3n+C<q){assert(!isSign(lower,q));windows++;}
   if(abs(L)*C+B**3n<q){assert(!isSign(upper,q));windows++;}
  }
 }
 if(p%4===1){
  let b=null;for(let j=2;j*j<p;j+=2){const a=Math.floor(Math.sqrt(p-j*j));if(a*a+j*j===p){b=BigInt(j);break}}
  assert.notEqual(b,null);const m=(p-1)/4,t=2n*b;quarter++;
  assert.equal(mod((t*fact[m]**2n)**2n,q),1n);
  if(t+1n<q)assert.notEqual(mod(fact[m]**4n,q),1n);
  let A=1n,B=1n,C=1n;
  for(let h=1;h<=Math.min(m,12);h++){
   A*=BigInt(4*h-3);B*=BigInt(4*h-1);C*=16n;
   const lo=mod(fact[m-h]**4n,q)===1n,up=mod(fact[m+h]**4n,q)===1n;
   if(lo){assert(isSign(mod(t*A**2n*powMod(C,q-2n,q),q),q));quarterHits++;}
   if(up){assert(isSign(mod(t*C*powMod(B**2n,q-2n,q),q),q));quarterHits++;}
   congruences+=2;
   if(t*A**2n+C<q){assert(!lo||(h===1&&b===8n));windows++;}
   if(t*C+B**2n<q){assert(!up);windows++;}
   if(h===1&&b===8n){assert(lo);exceptional.push({p,n:m-1,residue:String(fact[m-1]),hit:fact[m-1]===q-1n});}
  }
 }
}
function powMod(a,k,q){let z=1n;a%=q;while(k){if(k&1n)z=z*a%q;a=a*a%q;k>>=1n}return z;}
console.log(JSON.stringify({third,quarter,congruences,windows,thirdHits,quarterHits,exceptional},null,2));
const candidateRows=[];
function isPrime(p){if(p%2===0)return p===2;for(let i=3;i*i<=p;i+=2)if(p%i===0)return false;return p>1}
function facNumber(n,q){assert(n*q<Number.MAX_SAFE_INTEGER);let f=1;for(let i=1;i<=n;i++)f=f*i%q;return f}
let eligible=0,neg=0,pp=0,products=[];
for(let a=5;a*a+64<=100000000;a+=10){
 const q=a*a+64;if(!isPrime(q))continue;eligible++;const n=(q-5)/4,p=2*n+1;
 if(!isPrime(p))continue;pp++;
 const fq=facNumber(n,q);assert.equal(powMod(BigInt(fq),4n,BigInt(q)),1n);
 if(fq===q-1){neg++;const fp=facNumber(n,p);assert(fp===1||fp===p-1);
  if(fp===p-1)products.push({a,n,q,p,u:String(BigInt(q)*BigInt(p))});
 }
}
assert.equal(eligible,281);assert.equal(pp,46);assert.equal(neg,9);assert.equal(products.length,4);
console.log(JSON.stringify({eligible,pp,neg,products},null,2));