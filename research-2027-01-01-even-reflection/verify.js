// Independent deterministic verifier: node verify.js
"use strict";
const fs=require("node:fs"),path=require("node:path");
const load=n=>JSON.parse(fs.readFileSync(path.join(__dirname,n),"utf8"));
const cert=load("lucas_certificates.json"), hits=load("reflected_pairs.json"), factors=load("source_factors.json");
function gcd(a,b){if(a<0n)a=-a;while(b!==0n){const r=a%b;a=b;b=r;}return a}
function powmod(b,e,m){let r=1n;for(const digit of e.toString(2)){r=r*r%m;if(digit==="1")r=r*b%m;}return r}
let done=new Set(),active=new Set();
function prime(n){
  if(done.has(n))return;
  if(active.has(n))throw Error("cycle");active.add(n);
  const x=BigInt(n),c=cert[n];if(!c)throw Error("missing "+n);
  if(x===2n){if(c.factors.length||c.g!=="1")throw Error("base cert");}
  else{
    if(x<=2n)throw Error("bad prime");
    let product=1n, seen=new Set(), a=BigInt(c.g);
    for(const [p,e] of c.factors){
      if(seen.has(p)||BigInt(p)>=x||!Number.isInteger(e)||e<1)throw Error("bad factor");
      seen.add(p); prime(p);product*=BigInt(p)**BigInt(e);
      if(gcd(powmod(a,(x-1n)/BigInt(p),x)-1n,x)!==1n)throw Error("bad order "+n);
    }
    if(product!==x-1n||powmod(a,x-1n,x)!==1n)throw Error("bad product or Fermat "+n);
  }
  active.delete(n);done.add(n);
}
let fact=1n,prev=0,source=new Map();
for(const [a,ff] of factors){
  if(a%2||a<=prev)throw Error("bad source index");
  for(let i=prev+1;i<=a;i++)fact*=BigInt(i);
  if(ff.reduce((z,p)=>z*BigInt(p),1n)!==fact-1n)throw Error("source factor product differs");
  source.set(a,new Set(ff));prev=a;
}
let seen=new Set();
for(const h of hits){
  let a=BigInt(h.a), p=BigInt(h.p), q=BigInt(h.q), m=BigInt(h.m), u=BigInt(h.u);
  if(!source.get(h.a)?.has(h.p))throw Error("missing source");
  prime(h.p);prime(h.q);
  if(a<=0n||a%2n||p!==q+a||m!==q-1n||u!==p*q||seen.has(h.u))throw Error("invalid pair");
  let f=1n;for(let j=2n;j<=a;j++)f=f*j%p;
  if(f!==1n)throw Error("wrong small factorial remainder");
  seen.add(h.u);
}
if(done.size!==Object.keys(cert).length)throw Error("unused certificate");
console.log(JSON.stringify({pairs:hits.length,certificates:done.size,source_rows:factors.length,above_external_cutoff:hits.filter(h=>BigInt(h.u)>100000000000000n).length}));
