"use strict";
const assert=require("node:assert/strict");
const N=2000;
const prime=Array(N+1).fill(true); prime[0]=prime[1]=false;
for(let p=2;p*p<=N;p++)if(prime[p])for(let n=p*p;n<=N;n+=p)prime[n]=false;
const gcd=(a,b)=>{while(b){[a,b]=[b,a%b]}return a};
const divs=m=>{const a=[];for(let d=1;d*d<=m;d++)if(m%d===0){a.push(d);if(d*d!==m)a.push(m/d)}return a};
const factor=m=>{const f=[];for(let p=2;p*p<=m;p++)if(m%p===0){let a=0;while(m%p===0){m/=p;a++}f.push([p,a])}if(m>1)f.push([m,1]);return f};
const phi=m=>factor(m).reduce((a,[p])=>a/p*(p-1),m);
const mu=m=>factor(m).reduce((a,[p,k])=>k>1?0:-a,1);
const pow=(a,e,m)=>{let r=1;while(e){if(e%2)r=r*a%m;a=a*a%m;e=Math.floor(e/2)}return r};
const factmod=(n,m)=>{let a=1;for(let j=2;j<=n;j++)a=a*j%m;return a};
let fields=0, quotientValues=0, triples=0, ordinalChecks=0, directHits=0;
for(let q=7;q<=N;q+=4)if(prime[q]){
  fields++;
  const m=(q-1)/2, ff=factor(q-1), mf=factor(m), md=divs(m), ph=phi(m), least=mf[0][0];
  let g=2;while(ff.some(([ell])=>pow(g,(q-1)/ell,q)===1))g++;
  const log=Array(q).fill(-1);let x=1;
  for(let j=0;j<q-1;j++){assert.equal(log[x],-1);log[x]=j;x=x*g%q}
  assert.equal(x,1);
  // Integer Ramanujan sum (Möbius formula) checked against group order formula.
  const phiMap=new Map(md.map(h=>[h,phi(h)])), muMap=new Map(md.map(h=>[h,mu(h)]));
  for(let j=0;j<m;j++){
    const h=m/gcd(m,j);
    let c=0;
    for(const d of md)if(j%d===0)c+=d*muMap.get(m/d);
    assert.equal(c*phiMap.get(h),muMap.get(h)*ph);
    assert.equal(h===1,j===0);
    if(h>1&&muMap.get(h)>0)assert(phiMap.get(h)>=(least-1)**2);
    quotientValues++;
  }
  const f=Array(q).fill(1), freq=Array(q).fill(0);
  for(let n=1;n<q;n++)f[n]=f[n-1]*n%q;
  for(const a of f)freq[a]++;
  const maxMult=Math.max(...freq);
  const orders=new Map();
  for(let p=5;p<q;p+=4)if(prime[p]){
    const r=q+1-p;
    if(r<=2||r>=q||!prime[r])continue;
    assert.equal(r%4,3);
    const v=f[p-1],w=f[r-1];
    triples++;
    assert.equal(v*w%q,q-1);
    assert.equal((log[v]+log[w])%(q-1),m);
    const h=m/gcd(m,log[v]);
    const h2=m/gcd(m,log[w]);
    assert.equal(h,h2);
    assert.equal(pow(v*v%q,h,q),1);
    for(const [ell] of factor(h))assert.notEqual(pow(v*v%q,h/ell,q),1);
    ordinalChecks++;
    orders.set(h,(orders.get(h)||0)+1);
    const a=muMap.get(h), b=phiMap.get(h);
    const hit=h===1;
    assert.equal(hit,(v===q-1)!==(w===q-1));
    assert.equal(hit,v===1||v===q-1);
    if(hit){
      assert.equal(a,b);
      const anchor=v===q-1?p:r;
      assert.equal((factmod(anchor-1,anchor*q)+1)%(anchor*q),0);
      directHits++;
    }else{
      // Exact signed fifth false positive and cubic minorant bound.
      assert(a*(least-1)**2<=b);
      if(a>0){assert(b>=(least-1)**2);assert(mf.length>=2)}
    }
  }
  for(const [h,c] of orders)assert(c<=2*maxMult*phiMap.get(h));
}
console.log("Fields:",fields,"quotient classes:",quotientValues,"anchor triples:",triples);
console.log("Order tests:",ordinalChecks,"direct positive checks:",directHits);
console.log("All exact reflection, Ramanujan, orbit, multiplicity and score inequalities passed.");
