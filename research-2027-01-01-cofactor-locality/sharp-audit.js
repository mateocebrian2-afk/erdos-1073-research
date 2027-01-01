const assert = require("node:assert/strict");
const primes = n => {let a=[]; for(let i=2;i<=n;i++){if(a.every(q=>q*q>i || i%q!==0))a.push(i)}return a};
const mod=(a,m)=>(a%m+m)%m;
function inv(a,m){let x=1n,y=0n,b=m;a=mod(a,m);while(b){let k=a/b;[a,b]=[b,a-k*b];[x,y]=[y,x-k*y]}assert.equal(a,1n);return mod(x,m)}
function sqrt(a){if(a<2n)return a;let x=1n<<BigInt(Math.ceil(a.toString(2).length/2));for(;;){let y=(x+a/x)/2n;if(y>=x)return x;x=y}}
function count(L,r,q){r=mod(r,q);if(r===0n)r=q;return r>L?0n:(L-r)/q+1n}
let rows=0,pairs=0,last;
for(const p of primes(181).filter(p=>p>=31)){
  let F=1n,D=1n,P=BigInt(p);
  for(let i=2n;i<P;i++)F*=i;
  assert.equal((F+1n)%P,0n);
  let W=(F+1n)/P;
  let j = BigInt(Math.ceil(Math.log2(p))**2), pow=2n**j;
  if (F%pow!==0n) continue;
  D=F/pow; let L=2n**(j/2n);
  assert.equal(F%D,0n);
  assert.equal(F/D,pow);
  let band=primes(Math.floor(p**1.5)).filter(q=>q>p).map(q=>BigInt(q));
  let hits=band.map(q=>[q,mod(-W*inv(D,q),q)]);
  let S1=0n,S2=0n;
  for(let i=0;i<hits.length;i++){
    let [q,r]=hits[i];let n=count(L,r,q);S1+=n;rows++;
    let t=r===0n?q:r;assert.equal((W+D*t)%q,0n);
    for(let j=0;j<i;j++){
      let [s,u]=hits[j],t2=r+q*mod((u-r)*inv(q,s),s);
      assert.equal(t2%q,r);assert.equal(t2%s,u);
      S2+=count(L,t2,q*s);pairs++;
    }
  }
  assert(S1<L);assert(S1-S2>0n);
  // Construct concrete distinct nearby values, independently check each.
  let t0=1n;while(hits.some(([q])=>(W+D*t0)%q===0n))t0++;
  let t1=hits[0][1]||hits[0][0];assert(t0<=L&&t1<=L);
  assert(hits.every(([q])=>(W+D*t0)%q!==0n));
  assert(hits.some(([q])=>(W+D*t1)%q===0n));
  for(let t of [t0,t1]){let m=W+D*t;assert(m>W && (m-W)*(2n**((j+1n)/2n))<=P*W);assert.equal((P*m-1n)%D,0n)}
  last={p,band:band.length,roughShift:String(t0),hitShift:String(t1),lowerRough:Number((L-S1)*10000n/L)/10000,lowerHit:Number((S1-S2)*10000n/L)/10000};
}
console.log(JSON.stringify({primeResidueChecks:rows,pairCRTChecks:pairs,last},null,2));
