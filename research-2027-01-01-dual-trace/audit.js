const assert=require("node:assert/strict");
const X=200000,comp=new Uint8Array(X+1);comp[0]=comp[1]=1;for(let i=2;i*i<=X;i++)if(!comp[i])for(let j=i*i;j<=X;j+=i)comp[j]=1;
const bFor=new Uint16Array(X+1),LFor=new Int16Array(X+1);
for(let a=1;a*a<X;a+=2)for(let b=2;a*a+b*b<=X;b+=2)if(!comp[a*a+b*b])bFor[a*a+b*b]=b;
for(let M=1;27*M*M<4*X;M++)for(let l=M%2?1:2;l*l+27*M*M<=4*X;l+=2)if(l%3){let q=(l*l+27*M*M)/4;if(q%12===1&&!comp[q])LFor[q]=l%3===1?l:-l;}
function pow(a,n,q){a=(a%q+q)%q;let r=1;while(n){if(n%2)r=r*a%q;a=a*a%q;n=Math.floor(n/2)}return r}
function fac(n,q){assert(n*q<Number.MAX_SAFE_INTEGER);let f=1;for(let i=1;i<=n;i++)f=f*i%q;return f}
let qcount=0,eligible=0,fourth=0,cubeNeg=0,cubeSign=0,trueHits=[],reflectHits=[],rootSign=0,reflectSupply=0,checks=0,smallChecks=0;
for(let q=13;q<=X;q+=12){if(comp[q])continue;let b=bFor[q],L=LFor[q],t=(q-1)/12;assert(b&&L);qcount++;
 let suffix=new Int32Array(t+1);suffix[t]=1;for(let h=t-1;h>=0;h--)suffix[h]=suffix[h+1]*(3*t+h+1)%q;
 let T=suffix[0],coeff=pow(4*b*b,q-2,q)*((L+q)%q)%q,anchor=coeff*pow(T,3,q)%q;
 assert.equal(pow(anchor,4,q)*(4*b*b%q)%q,1);assert.equal(pow(anchor*T%q,3,q)*((L+q)%q)%q,1);
 let direct=null;if(q<=12000){direct=fac(3*t,q);assert.equal(anchor,direct);}
 let P=1;
 for(let h=0;h<=t;h++){let n=3*t+h;if(h>0){P=P*n%q;if(direct!==null)direct=direct*n%q;}let y=anchor*P%q;if(direct!==null){assert.equal(y,direct);smallChecks++}
  let p=n+1;if(comp[p])continue;eligible++;let R=suffix[h],c4=pow(P,4,q)===4*b*b%q,c3=(((L+q)%q)*pow(R,3,q))%q;c3=c3===q-1;
  let c3s=(((L+q)%q)*pow(R,3,q))%q;c3s=c3s===1||c3s===q-1;let y2=y*y%q;
  assert.equal((c4&&c3),(y===q-1));assert.equal((c4&&c3s),(y2===1));checks++;
  if(c4)fourth++;if(c3)cubeNeg++;if(c3s)cubeSign++;if(c4&&c3s)rootSign++;
  let r=q-n;if(!comp[r])reflectSupply++;
  if(y===q-1){assert.equal(fac(n,q),q-1);trueHits.push({q,p,n,h,g:t-h,L,b,u:String(BigInt(q)*BigInt(p))})}
  if(y===1&&!comp[r]){let n2=q-1-n;assert.equal(fac(n2,q),q-1);reflectHits.push({q,p:r,n:n2,h,g:t-h,L,b,u:String(BigInt(q)*BigInt(r))})}
 }
}
assert.equal(qcount,4472);assert.equal(eligible,3410847);assert.equal(fourth,156);assert.equal(cubeNeg,137);assert.equal(rootSign,79);assert.equal(trueHits.length,44);assert.equal(reflectHits.length,7);
assert.equal(new Set([...trueHits,...reflectHits].map(x=>x.u)).size,51);
console.log(JSON.stringify({X,qcount,eligible,fourth,cubeNeg,cubeSign,rootSign,reflectSupply,checks,smallChecks,trueCount:trueHits.length,reflectCount:reflectHits.length,trueHits,reflectHits},null,2));
