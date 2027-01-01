// Reproduce from the pinned external incidence file and previous repository outputs.
// Usage: node audit.js <inc_1e12.txt> [repo_root]
// Number arithmetic below is exact under explicit bounds; BigInt used otherwise.
const fs=require('fs'),path=require('path');
const input=process.argv[2],root=process.argv[3]||path.join(__dirname,'..');
const lines=fs.readFileSync(input,'utf8').trim().split(/\r?\n/);if(lines.length!==251638)throw Error('wrong input');
const assert=(x,s)=>{if(!x)throw Error(s||'assert')};
function pow(a,n,m){let r=1n;while(n){if(n&1n)r=r*a%m;a=a*a%m;n>>=1n}return r}
function prime(n){let N=BigInt(n);if(N<2n)return false;for(let p of [2n,3n,5n,7n,11n,13n,17n,19n,23n,29n,31n,37n])if(N%p===0n)return N===p;let d=N-1n,s=0;while(!(d&1n)){d>>=1n;s++;}for(let a of [2n,325n,9375n,28178n,450775n,9780504n,1795265022n]){a%=N;if(!a)continue;let y=pow(a,d,N);if(y===1n||y===N-1n)continue;let ok=false;for(let i=1;i<s;i++){y=y*y%N;if(y===N-1n){ok=true;break;}}if(!ok)return false;}return true;}
let up=new Map(),rev=new Map();
for(let s of lines){let [a,p,v]=s.split(/\s+/).map(Number);assert(a<p);if(!(a%2&&p%2))continue;let m=p-1-a,q=2*m+1;if(q<=3||q===p||!prime(q))continue;(q>p?up:rev).set(`${a},${p}`,[a,p,q,m]);}
const candidates=[...up.values()];assert(candidates.length===6998);assert(rev.size===3880);
let Q=Math.max(...candidates.map(r=>r[2])),maxL=Math.floor(Math.sqrt(Q)/2)+1;
let c=new Uint8Array(maxL+1),pr=[];for(let p=2;p<=maxL;p++)if(!c[p]){pr.push(p);if(p*p<=maxL)for(let j=p*p;j<=maxL;j+=p)c[j]=1;}
function powSmall(a,n,p){let r=1;while(n){if(n%2)r=r*a%p;a=a*a%p;n=Math.floor(n/2)}return r}
function parity(q){
 let L=Math.floor(Math.sqrt(q)/2),A=Math.floor(Math.sqrt(q/3));
 while(4*(L+1)**2<=q)L++;while(4*L*L>q)L--;while(3*(A+1)**2<=q)A++;while(3*A*A>q)A--;
 let bulk=0,strip=0,pc=0,lcm=1n;
 for(let l of pr){if(l>L)break;let split=l===2?q%8===7:powSmall((l-q%l)%l,(l-1)/2,l)===1;let r=l;while(r<=L){pc++;if(split)bulk++;lcm=lcm*BigInt(l)%BigInt(q);r*=l;}}
 for(let a=L+1;a<=A;a++){let v=4*a*a-q,b=Math.ceil(Math.sqrt(v));while(b*b<v)b++;while(b>0&&(b-1)*(b-1)>=v)b--;if(b%2===0)b++;if(b<1)b=1;for(;b<a;b+=2)if((q+b*b)%(4*a)===0)strip++;}
 let x=pow(lcm,BigInt((q-1)/2),BigInt(q));assert(x===1n||x===BigInt(q-1));assert((bulk+pc)%2===Number(x===BigInt(q-1)));
 return [bulk,strip,Number((bulk+strip)%2===0)];
}
let pcache=new Map(),tab={},res=[],dual=[0,0],steps=0;
for(let [a,p,q,m] of candidates){
 if(!pcache.has(q))pcache.set(q,parity(q));
 let [b,s,neg]=pcache.get(q);res.push([a,p,q,m,b,s,neg]);
 let k=`${b%2}${s%2}`;tab[k]=(tab[k]||0)+1;
 let r=1;assert((q-1)*(2*a-1)<=Number.MAX_SAFE_INTEGER);
 for(let j=1;j<=a;j++)r=r*(2*j-1)%q;
 let t=Number(pow(2n,BigInt(a),BigInt(q)));if(r===q-t)dual[0]++;if(r===t)dual[1]++;steps+=a;
}
console.log('larger midpoint',res.length,'distinct q',pcache.size,'negative',res.reduce((n,r)=>n+r[6],0),'bulk/strip',JSON.stringify(tab),'dual signs',dual,'ratio steps',steps);
let map=new Map(res.map(r=>[`${r[0]},${r[1]},${r[2]}`,r]));
let old=new Set();for(let [file,idx] of [['research-2027-01-01-wilson/wilson_combined.tsv',-1],['research-2027-01-01-half-center/center_pairs.tsv',-1],['research-2027-01-01-reflected-collisions/new_reflections.tsv',0],['research-2027-01-01-midpoint-completion/new_midpoint_pairs.tsv',0]]){
 for(let l of fs.readFileSync(path.join(root,file),'utf8').trim().split(/\r?\n/)){let w=l.split(/\s+/);old.add(w[idx<0?w.length-1:idx]);if(file.includes('midpoint-completion')){let [u,m,p,q,a,h]=w;let r=map.get(`${a},${p},${q}`);assert(r&&r[6]===1&&Number(h)%4===1,'prior positive sign');}}
}
const fact=(n,p)=>{assert((p-1)*n<=Number.MAX_SAFE_INTEGER);let r=1;for(let j=2;j<=n;j++)r=r*j%p;return r;};
let above=[...rev.values()].filter(([a,p,q,m])=>p*q>1e12),added=[],pos=0,fullSteps=0;assert(above.length===187);
for(let [a,p,q,m] of above){assert(prime(p));assert(fact(a,p)===p-1);let s=fact(m,q);assert(s===1||s===q-1);if(s!==q-1)continue;pos++;let u=BigInt(p)*BigInt(q);if(old.has(u.toString()))continue;let f=1n;for(let j=2n;j<=BigInt(m);j++)f=f*j%u;assert(f===u-1n);fullSteps+=m-1;added.push([u.toString(),m,q,p,a]);}
added.sort((x,y)=>BigInt(x[0])<BigInt(y[0])?-1:1);assert(added.length===96&&pos===96);
console.log('smaller midpoint',rev.size,'above 10^12',above.length,'positive',pos,'new',added.length,'large witness steps',fullSteps);
fs.writeFileSync(path.join(__dirname,'reverse_midpoint_new.tsv'),added.map(r=>r.join(' ')).join('\n')+'\n');
