"use strict";
const assert=require("node:assert/strict");
const N=10000,prime=Array(N+1).fill(true);prime[0]=prime[1]=false;
for(let p=2;p*p<=N;p++)if(prime[p])for(let n=p*p;n<=N;n+=p)prime[n]=false;
const pow=(a,e,m)=>{let r=1;while(e){if(e%2)r=r*a%m;a=a*a%m;e=Math.floor(e/2)}return r};
function rank(rows,n){
  rows=rows.slice();let r=0;
  for(let col=0;col<n&&r<rows.length;col++){
    const bit=1n<<BigInt(col);
    let pivot=r;while(pivot<rows.length&&(rows[pivot]&bit)===0n)pivot++;
    if(pivot===rows.length)continue;
    [rows[r],rows[pivot]]=[rows[pivot],rows[r]];
    for(let i=r+1;i<rows.length;i++)if(rows[i]&bit)rows[i]^=rows[r];
    r++;
  }
  return r;
}
function matrix(rows,cols,predicate){
  return rows.map(a=>{let b=0n;for(let j=0;j<cols.length;j++)if(predicate(a,cols[j]))b|=1n<<BigInt(j);return b});
}
const chooseParity=(n,k)=>Number((BigInt(n)&BigInt(k))===BigInt(k));
let fields=0,anchors=0,ratioChecks=0,parityChecks=0,rankChecks=0;
for(let q=7;q<=N;q+=4)if(prime[q]){
  fields++;const m=(q-1)/2,H=Math.min(m-1,Math.ceil(4*q**(4/7+0.001)));
  let A=1,B=1,v=1;
  const inv2=pow(2,q-2,q),lower=[],numerator=[],denominator=[];
  for(let k=1;k<=H;k++){
    A=A*(2*k-1)%q;B=B*2%q;v=v*(2*k-1)*inv2%q;
    if(k%2===1&&prime[m-k+1]&&prime[m+k+1]){
      lower.push(v*v%q);numerator.push(A);denominator.push(B);anchors++;
    }
  }
  const upper=lower.map(x=>pow(x,q-2,q));const full=[...lower,...upper];
  const S=new Set(lower),D=new Set(full),crossSize=[...S].filter(x=>S.has(pow(x,q-2,q))).length;
  const Bmat=matrix(lower,lower,(x,y)=>x*y%q===1);
  const Fmat=matrix(full,full,(x,y)=>x===y);
  const rb=rank(Bmat,lower.length),rf=rank(Fmat,full.length);
  assert.equal(rb,crossSize);assert.equal(rf,D.size);rankChecks+=2;
  const P=lower.filter(x=>x===1).length;
  assert.equal(rb%2,P>0?1:0);assert.equal(rf%2,P>0?1:0);
  assert.equal(rf-rb,2*(S.size-crossSize));
  for(let i=0;i<lower.length;i++)for(let j=0;j<lower.length;j++){
    const a=numerator[i]*numerator[j]%q,b=denominator[i]*denominator[j]%q;
    assert.equal(lower[i]*lower[j]%q===1,a===b||(a+b)%q===0);
    ratioChecks++;
  }
  const multiplicities=new Map();
  for(const u of full)multiplicities.set(u,(multiplicities.get(u)||0)+1);
  const histogram=new Map();
  for(const n of multiplicities.values())histogram.set(n,(histogram.get(n)||0)+1);
  const odd=[...histogram].filter(([n,c])=>c%2===1).map(([n])=>n);
  assert.deepEqual(odd,P>0?[2*P]:[]);
  let largest=0,recovered=0;
  for(let j=1;j<=full.length;j++){
    let E=0;for(const f of multiplicities.values())E^=chooseParity(f,j);
    assert.equal(E,chooseParity(2*P,j));
    if(E)largest=j;parityChecks++;
  }
  for(let b=0;(2**(b+1))<=full.length;b++){
    let E=0;for(const f of multiplicities.values())E^=chooseParity(f,2**(b+1));
    recovered+=E*2**b;
  }
  assert.equal(largest,2*P);assert.equal(recovered,P);
}
console.log("Fields:",fields,"genuine input orbits:",anchors,"GF(2) rank checks:",rankChecks);
console.log("Independent cross-product ratio checks:",ratioChecks,"collision parity checks:",parityChecks);
console.log("Both rank parities and binary reconstruction passed; no new witness claim.");
