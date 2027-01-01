const assert=require("node:assert/strict");
const fact=[1n];for(let n=1;n<=1024;n++)fact.push(fact[n-1]*BigInt(n));
let tails=0,divisibility=0,dominance=0,rank=0;
for(const N of [256,384,512,768,1024]){
 const nb=BigInt(N);
 for(const H of [1,2,3,4,5,8,12,16,24,32]){
  let max=Math.floor(N/(16*H));if(max<2)continue;
  for(const J of new Set([2,Math.min(max,5),max])){
   let T=nb**BigInt(J-1);
   assert.equal(16*J*H<=N,true);
   const ratio=fact[N]/fact[N-H];assert(ratio<=nb**BigInt(H));
   assert(T< BigInt(N-H)**BigInt(J)-1n);dominance++;
   for(const j of [J-1,J]){
    let D=fact[j]*fact[N]**BigInt(j),right=fact[N-H]**BigInt(j+1);
    assert(2n*BigInt(H)*T*D<right);tails++;
    for(const n of new Set([N-H+1,N-Math.floor(H/2),N]))for(const k of new Set([1,Math.max(1,Math.floor(j/2)),j])){
     assert.equal(D%(BigInt(k)*fact[n]**BigInt(k)),0n);divisibility++;
    }
   }
   if(64*H*H<=N){assert(Math.floor(N/(16*H))>=4*H);rank++;}
  }
 }
}
console.log(JSON.stringify({tails,divisibility,dominance,rank},null,2));