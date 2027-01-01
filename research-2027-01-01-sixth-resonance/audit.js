"use strict";
const assert=require("node:assert/strict");
const gcd=(a,b)=>{while(b){[a,b]=[b,a%b]}return a};
const fact=n=>{const f=[];for(let p=2;p*p<=n;p++)if(n%p===0){let a=0;while(n%p===0){n/=p;a++}f.push([p,a])}if(n>1)f.push([n,1]);return f};
let moduli=0,coefficients=0,repeated=0,resonanceChecks=0;
for(let m=3;m<=201;m+=2){
  moduli++;
  const fs=fact(m);
  if(fs.some(([p,a])=>a>1))repeated++;
  const units=Array.from({length:m},(_,i)=>i).filter(i=>gcd(i,m)===1);
  const L=BigInt(units.length);
  let a=Array(m).fill(0n);a[0]=1n;
  for(let j=0;j<6;j++){
    const b=Array(m).fill(0n);
    for(let i=0;i<m;i++)for(const u of units)b[(i+u)%m]+=a[i];
    a=b;
  }
  assert.equal(a.reduce((z,v)=>z+v,0n),L**6n);
  for(let t=0;t<m;t++){
    let formula=1n;
    for(const [p,k] of fs){
      const pp=BigInt(p),c=t%p===0?pp-1n:-1n;
      const numerator=(pp-1n)**6n+c;
      assert.equal(numerator%pp,0n);
      formula*=pp**BigInt(5*(k-1))*(numerator/pp);
    }
    assert.equal(a[t],formula);
    assert(a[t]>0n);
    coefficients++;
  }
  const exactPermutation=L+9n*L*(L-1n)+6n*L*(L-1n)*(L-2n);
  assert(exactPermutation<=6n*L**3n);
  assert(exactPermutation<=a[0]);
  assert(a[0]*BigInt(m)>=L**6n);
  resonanceChecks++;
}
console.log("Odd moduli:",moduli,"nonsquarefree:",repeated,"exact Fourier coefficients:",coefficients);
console.log("Principal resonance and permutation-subset tests:",resonanceChecks);
console.log("All sixfold integer convolution identities passed.");
