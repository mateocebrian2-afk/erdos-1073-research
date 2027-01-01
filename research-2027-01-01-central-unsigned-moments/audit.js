"use strict";
const assert=require("node:assert/strict");
const N=1500,prime=Array(N+1).fill(true);prime[0]=prime[1]=false;
for(let p=2;p*p<=N;p++)if(prime[p])for(let n=p*p;n<=N;n+=p)prime[n]=false;
const pow=(a,e,m)=>{let r=1;while(e){if(e%2)r=r*a%m;a=a*a%m;e=Math.floor(e/2)}return r};
const factmod=(n,m)=>{let a=1;for(let j=2;j<=n;j++)a=a*j%m;return a};
const fact=(n)=>{const a=[];for(let p=2;p*p<=n;p++)if(n%p===0){a.push(p);while(n%p===0)n/=p}if(n>1)a.push(n);return a};
let fields=0,phaseChecks=0,ratioChecks=0,anchorOrbits=0,parityChecks=0;
for(let q=7;q<=N;q+=4)if(prime[q]){
  fields++;
  const m=(q-1)/2,H=Math.min(m-1,Math.floor(q**0.63));
  const f=Array(q).fill(1);
  for(let n=1;n<q;n++)f[n]=f[n-1]*n%q;
  assert.equal(f[m]*f[m]%q,1);
  const inverseTwo=pow(2,q-2,q),v=Array(H+1).fill(1),freq=Array(q).fill(0);
  let formalHits=0;
  for(let k=1;k<=H;k++){
    v[k]=v[k-1]*(2*k-1)*inverseTwo%q;
    assert.equal(f[m+k]*f[m+k]%q,v[k]*v[k]%q);
    assert.equal(f[m-k]*v[k]%q===1||f[m-k]*v[k]%q===q-1,true);
    phaseChecks+=2;
    const p=m-k+1,r=m+k+1;
    if(k%2===1&&prime[p]&&prime[r]){
      anchorOrbits++;
      const hk=v[k]===1||v[k]===q-1;
      assert.equal(hk,(f[m+k]===q-1)!==(f[m-k]===q-1));
      const lo=f[m-k]*f[m-k]%q,hi=f[m+k]*f[m+k]%q;
      freq[lo]++;freq[hi]++;
      let h=m;for(const ell of fact(m))while(h%ell===0&&pow(v[k]*v[k]%q,h/ell,q)===1)h/=ell;
      assert.equal(h===1,hk);
      if(hk){
        formalHits++;
        const p0=f[m-k]===q-1?p:r;
        assert.equal((factmod(p0-1,p0*q)+1)%(p0*q),0);
      }
    }
  }
  for(let i=0;i<H;i++){
    let B=1n,P=1n;
    for(let j=i+1;j<=H;j++){
      B*=BigInt(2*j-1);P*=2n;
      assert(B!==P);assert(B+P>0n);
      const eq=v[i]*v[i]%q===v[j]*v[j]%q;
      const div=(B-P)%BigInt(q)===0n||(B+P)%BigInt(q)===0n;
      assert.equal(eq,div);ratioChecks++;
    }
  }
  // Quotient class has representative v²; full list is inverse-symmetric.
  const D=freq.filter(x=>x>0).length;
  assert.equal(D%2,formalHits>0?1:0);
  const hist=new Map();
  for(const n of freq)if(n>0)hist.set(n,(hist.get(n)||0)+1);
  const odd=[...hist].filter(([n,c])=>c%2===1).map(([n])=>n);
  assert.deepEqual(odd,formalHits>0?[2*formalHits]:[]);
  parityChecks++;
}
console.log("Fields:",fields,"exact phase identities:",phaseChecks);
console.log("Independent BigInt short ratio tests:",ratioChecks);
console.log("Central anchor orbits:",anchorOrbits,"global parity/histogram checks:",parityChecks);
console.log("Exact phase, ratio, and all collision criteria passed.");
