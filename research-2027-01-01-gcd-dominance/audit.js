const assert=require("node:assert/strict");
const fact=[1n];for(let n=1;n<=2048;n++)fact.push(fact[n-1]*BigInt(n));
const gcd=(a,b)=>{while(b)[a,b]=[b,a%b];return a};
let pairChecks=0,ratioDominance=0,cofactorDominance=0;
for(const N of [128,256,512,1024,2048]){
 let H=Math.floor(Math.sqrt(N)*0.8),indices=Array.from({length:H},(_,j)=>N-H+1+j);
 let G=indices.map(n=>fact[n]+1n);
 for(let i=0;i<H;i++){
  let n=indices[i],shared=1n,denom=1n;
  for(let j=0;j<H;j++)if(j!==i){
   let m=indices[j],low=Math.min(n,m),high=Math.max(n,m),common=gcd(G[i],G[j]);
   let gap=fact[high]/fact[low]-1n;
   assert.equal(gap%common,0n);
   shared*=common;if(m>n)denom*=fact[m]/fact[n];pairChecks++;
  }
  assert(G[i]>shared*denom);ratioDominance++;
  for(let K of [2,3,5,10]){assert(G[i]>BigInt(N)**BigInt(K)*shared);cofactorDominance++;}
 }
}
console.log(JSON.stringify({pairChecks,ratioDominance,cofactorDominance},null,2));