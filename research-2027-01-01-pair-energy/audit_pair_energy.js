// Usage: node audit_pair_energy.js /path/to/pinned/u_1e12.txt
"use strict";
const fs = require("node:fs");
const crypto = require("node:crypto");
const bytes = fs.readFileSync(process.argv[2]);
const sha = crypto.createHash("sha256").update(bytes).digest("hex");
if (sha !== "2c8ccdcf7fc248f08dd45b47b1bd58d76d6f2258cfb5c7625a048e181a05f320") throw Error("Input hash mismatch: "+sha);
const rows = bytes.toString().trim().split(/\n/).map(x=>x.trim().split(/\s+/).map(Number));
const spf=new Uint32Array(1000001), ps=[];
for(let i=2;i<=1e6;i++) if(!spf[i]) {
  ps.push(i);
  if(i*i<=1e6)for(let j=i*i;j<=1e6;j+=i)if(!spf[j])spf[j]=i;
}
const counts={},edges=new Map(),table=new Map(),higher=[];
for(const [u,n] of rows){
  let a=u, fac=[];
  for(const p of ps){
    if(p*p>a)break;
    while(a%p===0){a/=p;fac.push(p);}
  }
  if(a>1)fac.push(a);
  if(fac.length<2||fac.reduce((x,y)=>x*y,1)!==u||fac.some(p=>p<=n)||table.has(u))throw Error("bad row "+u);
  counts[fac.length]=(counts[fac.length]??0)+1;
  table.set(u,fac.length);
  if(fac.length===2){
    let [p,q]=fac;
    if(!edges.has(p))edges.set(p,new Set());
    if(!edges.has(q))edges.set(q,new Set());
    edges.get(p).add(q);edges.get(q).add(p);
  }else higher.push([u,fac]);
}
let checks=0,missing=[];
for(const [u,fac] of higher)
  for(let i=0;i<fac.length;i++)for(let j=i+1;j<fac.length;j++){
    checks++;
    if(table.get(fac[i]*fac[j])!==2)missing.push([u,fac[i],fac[j]]);
  }
if(missing.length)throw Error(JSON.stringify(missing));
let graphTri=0,graphTriBelow=0,graphActualBelow=0,unlisted=[],directedEdges=0,weightedD=0,weightedT=0,exp=.25;
for(const [p,ns] of edges){
  directedEdges+=ns.size;
  for(const q of ns){
    if(p>q)continue;
    weightedD+=(p*q)**(-exp);
    const qs=edges.get(q);
    for(const r of (ns.size<=qs.size?ns:qs)){
      if(r<q||!ns.has(r)||!qs.has(r))continue;
      graphTri++;
      const u=BigInt(p)*BigInt(q)*BigInt(r);
      if(u<=1000000000000n){
        graphTriBelow++;
        if(table.get(Number(u))===3){graphActualBelow++;weightedT+=Number(u)**(-exp)}
        else unlisted.push([String(u),p,q,r]);
      }
    }
  }
}
console.log(JSON.stringify({sha,counts,vertices:edges.size,directedEdges,checks,missing,graphTri,graphTriBelow,graphActualBelow,unlisted,weightedD,weightedT,triangleBound:(2*weightedD)**1.5},null,2));
