"use strict";
const assert=require("node:assert/strict");
const N=4000;
const prime=Array(N+1).fill(true);prime[0]=prime[1]=false;
for(let p=2;p*p<=N;p++)if(prime[p])for(let n=p*p;n<=N;n+=p)prime[n]=false;
const pow=(a,e,m)=>{let r=1;while(e){if(e%2)r=r*a%m;a=a*a%m;e=Math.floor(e/2)}return r};
const inv=(a,q)=>pow(a,q-2,q);
const ishit=(v,q)=>v===1||v===q-1;
function choose(a,C,q,offset=0){
  const bad=new Set();
  for(const n of C){const c=inv(a[n],q);bad.add(c);bad.add(q-c)}
  assert(bad.size<=2*C.length);
  for(let i=0;i<q-1;i++){const c=1+(offset+i)%(q-1);if(!bad.has(c))return c}
  throw Error("No permitted phase");
}
function modelfrom(a,m,phase,q){
  const b=a.slice();
  for(let n=1;n<m;n++){const c=phase(n);b[n]=a[n]*c%q;b[2*m-n]=a[2*m-n]*inv(c,q)%q}
  return b;
}
function verify(q,a,b,C,bound){
  const m=(q-1)/2;
  assert.equal(b[0],a[0]);assert.equal(b[m],a[m]);assert.equal(b[2*m],a[2*m]);
  let defects=0,hits=0;
  for(let n=0;n<q;n++){
    assert.equal(b[n]*b[2*m-n]%q,n%2===0?q-1:1);
    if(n<q-1&&b[n]*(n+1)%q!==b[n+1])defects++;
  }
  assert(defects<=bound);
  for(const n of C){
    assert.equal(ishit(b[n],q),ishit(b[2*m-n],q));
    if(ishit(b[n],q))hits++;
  }
  return {defects,hits};
}
let fields=0,nonempty=0,orbits=0,rotatedRatios=0,stepChecks=0,forcedHits=0;
for(let q=7;q<=N;q+=4)if(prime[q]){
  fields++;const m=(q-1)/2,a=Array(q).fill(1),C=[];
  for(let n=1;n<q;n++)a[n]=a[n-1]*n%q;
  for(let n=2;n<m;n+=2)if(prime[n+1]&&prime[q-n])C.push(n);
  assert(C.length<m);orbits+=C.length;
  const c0=choose(a,C,q,17),b0=modelfrom(a,m,n=>c0,q);
  const x0=verify(q,a,b0,C,4);assert.equal(x0.hits,0);
  assert.equal(x0.defects,c0===1?0:4);
  stepChecks+=q-1;
  if(C.length){
    nonempty++;
    const c1=inv(a[C[0]],q),b1=modelfrom(a,m,n=>c1,q);
    const x1=verify(q,a,b1,C,4);
    assert(x1.hits>=1);forcedHits+=x1.hits;
    assert.equal(x1.defects,c1===1?0:4);
    stepChecks+=q-1;
    for(const n of C)for(const j of C){
      assert.equal(a[n]*b0[j]%q,a[j]*b0[n]%q);
      assert.equal(b1[n]*b0[j]%q,b1[j]*b0[n]%q);
      rotatedRatios++;
    }
  }
  const H=Math.max(1,Math.floor(Math.sqrt(m)));
  const block=n=>Math.floor((n-1)/H),cs=[];
  for(let j=0;j<Math.ceil((m-1)/H);j++){
    cs[j]=choose(a,C.filter(n=>block(n)===j),q,37*j+11);
  }
  const bb=modelfrom(a,m,n=>cs[block(n)],q);
  const xb=verify(q,a,bb,C,2*Math.ceil((m-1)/H)+2);
  assert.equal(xb.hits,0);
  stepChecks+=q-1;
  for(let n=1;n<m-1;n++)if(block(n)===block(n+1)){
    assert.equal(bb[n]*(n+1)%q,bb[n+1]);
    assert.equal(bb[2*m-n-1]*(2*m-n)%q,bb[2*m-n]);
  }
}
console.log("Fields:",fields,"nonempty:",nonempty,"prime anchor orbits:",orbits);
console.log("Checked within-half ratios:",rotatedRatios,"recurrence links:",stepChecks);
console.log("Comparison-only forced hits:",forcedHits,"no-hit models: verified.");
