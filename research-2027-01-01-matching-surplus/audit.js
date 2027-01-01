// node audit.js /path/to/pinned/incidences.tsv
"use strict";
const fs=require("node:fs"),crypto=require("node:crypto");
const bytes=fs.readFileSync(process.argv[2]);
const sha=crypto.createHash("sha256").update(bytes).digest("hex");
if(sha!=="c507d785bb5df24de9d64240830ac71fa5fbad88a4e65eb7e00ca9a20f4b609d") throw Error("Input hash mismatch: "+sha);
const rows=bytes.toString().trim().split(/\n/).map(x=>x.trim().split(/\s+/).map(Number));
if(rows.length!==5106)throw Error("wrong input size");
const audit=function audit(rows){
 let adj=new Map(),lab=new Map();for(let [n,p] of rows){if(!adj.has(n))adj.set(n,new Set());adj.get(n).add(p);if(!lab.has(p))lab.set(p,new Set());lab.get(p).add(n)}
 let matchP=new Map(),matchR=new Map();function augment(n,seen){for(let p of adj.get(n)){if(seen.has(p))continue;seen.add(p);let old=matchP.get(p);if(old===undefined||augment(old,seen)){matchP.set(p,n);matchR.set(n,p);return true}}return false}
 for(let n of Array.from(adj.keys()).sort((a,b)=>adj.get(b).size-adj.get(a).size||a-b))augment(n,new Set());
 let edges=new Set(),matchedProducts=new Set(),S=0,U=0;
 function edge(p,q){return p<q?`${p}:${q}`:`${q}:${p}`}
 for(let [n,ns] of adj){let ps=[...ns];for(let i=0;i<ps.length;i++)for(let j=i+1;j<ps.length;j++)edges.add(edge(ps[i],ps[j]));let a=matchR.get(n);if(a!==undefined){S+=ns.size-1;for(let p of ns)if(p!==a)matchedProducts.add(edge(a,p))}else U+=ns.size-1}
 let unmatchedProducts=new Set();for(let [p,ns] of lab)if(!matchP.has(p)){let n=ns.values().next().value;let a=matchR.get(n);if(a===undefined)throw Error("nonmaximal");unmatchedProducts.add(edge(p,a))}
 let I=rows.length,R=adj.size,D=lab.size,M=matchR.size,B=edges.size,L=R-M,unpaired=D-M,maxUnmatchedDegree=0;for(let [n,ps]of adj)if(!matchR.has(n))maxUnmatchedDegree=Math.max(maxUnmatchedDegree,ps.size);
 if(I-R!==S+U||S>2*B||unpaired> B||U>L*Math.sqrt(2*B)+1e-8||matchedProducts.size*2<S||unmatchedProducts.size!==unpaired)throw Error("bound fail");
 let target=Math.max(I-R-2*B,0);if(BigInt(target)**2n>2n*BigInt(B)*BigInt(B+R-D)**2n)throw Error("square bound");
 let surplus=I-R,A=Math.max(0,R-D);
 // smallest integer b satisfying necessary inequality; use exact squared integer comparisons.
 let lo=0,hi=B;while(lo<hi){let b=(lo+hi)>>1;let u=Math.max(0,surplus-2*b),l=b+R-D;let ok=l>=0 && BigInt(u)**2n<=2n*BigInt(b)*BigInt(l)**2n;if(ok)hi=b;else lo=b+1}
 return {I,R,D,M,L,B,unmatchedLabels:unpaired,matchedSurplus:S,unmatchedSurplus:U,maxUnmatchedDegree,matchedProducts:matchedProducts.size,unmatchedProducts:unmatchedProducts.size,exactMarginalBound:lo,sqrtMass:Math.sqrt(1)*[...lab.values()].reduce((z,x)=>z+Math.sqrt(x.size),0),unweightedGap:I-R}
};
const real=[];
for(let [N,Q] of [[512,2**20],[1024,2**24],[2048,2**28],[4096,2**30]])
  for(let mode of ["all","high"]){
    const zz=rows.filter(([n,p])=>n<=N&&p<=Q&&(mode==="all"||p>N));
    real.push({N,Q,mode,...audit(zz)})
  }
function model(m,k){const R=m*m,D=R,z=[];for(let n=1;n<=m;n++)for(let p=1;p<=k;p++)z.push([n,p]);for(let p=k+1;p<=D;p++)z.push([m+1+(p-k-1)%(R-m),p]);return z}
const models=[16,64,256].map(m=>({m,k:Math.round(Math.sqrt(m)),...audit(model(m,Math.round(Math.sqrt(m))))}));
console.log(JSON.stringify({real,models},null,2));
