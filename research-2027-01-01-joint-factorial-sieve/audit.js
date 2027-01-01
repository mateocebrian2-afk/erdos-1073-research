const assert=require("node:assert/strict");
const primes=n=>{let a=[];for(let i=2;i<=n;i++)if(a.every(q=>q*q>i||i%q!==0))a.push(i);return a};
const fall=(r,k)=>{let a=1n;for(let j=0;j<k;j++){if(j>=r)return 0n;a*=BigInt(r-j)}return a};
const pow=(n,k)=>BigInt(n)**BigInt(k);
let cases=0,pairs=0,ratioChecks=0,tuples=0,maskedTuples=0,last;
for(const X of [50,100,200,400,700]){
  const P=primes(2*X),Q=P.filter(q=>q>X),Qn=Q.length;
  const N=X-1-Math.ceil(X/2)+1, anchors=P.filter(p=>p-1>=Math.ceil(X/2)&&p-1<X).map(p=>p-1);
  const F=Q.map(q=>{let a=[1];for(let n=1;n<X;n++)a.push(a[n-1]*n%q);return a});
  const R=anchors.map(n=>anchors.map(m=>F.reduce((s,f)=>s+(f[n]===f[m]),0)));
  for(let i=0;i<anchors.length;i++)for(let j=0;j<anchors.length;j++){
    const r=R[i][j],h=Math.abs(anchors[i]-anchors[j]);
    if(i!==j){assert(r<=h);pairs++;}
    for(let k=1;k<=Math.min(Qn,4);k++){assert(pow(Qn,k)*fall(r,k)<=pow(r,k)*fall(Qn,k));ratioChecks++;}
  }
  for(const k of [1,2,3,4].filter(k=>k<=Qn)){
    const H=Math.min(N,Math.max(1,Math.floor(Qn**(k/(k+1))))),B=Math.ceil(N/H);
    const counts=new Map();
    for(let n of anchors){let b=Math.floor((n-Math.ceil(X/2))/H);counts.set(b,(counts.get(b)||0)+1)}
    const M=Math.max(0,...counts.values()),den=fall(Qn,k),qpow=pow(Qn,k),hpow=pow(H,k);
    for(const mode of ["ones","signed"]){
      const A=anchors.map((n,i)=>mode==="ones"?1n:BigInt((i%3===0?-1:1)*(1+i%3)));
      const B0=A.reduce((s,a)=>s+a*a,0n);
      let J=0n;
      for(let i=0;i<anchors.length;i++)for(let j=0;j<anchors.length;j++)J+=A[i]*A[j]*fall(R[i][j],k);
      assert(J>=0n);assert(J*qpow<=den*BigInt(B)*B0*(qpow+BigInt(M)*hpow));cases++;
      if(k<=2 || (X<=100&&k===3)){
        let direct=0n,masked=0n;
        function rec(chosen){
          if(chosen.length===k){
            const map=new Map(),mm=new Map();
            for(let i=0;i<anchors.length;i++){
              const n=anchors[i],key=chosen.map(j=>F[j][n]).join(",");
              map.set(key,(map.get(key)||0n)+A[i]);
              if((n+chosen[0])%3!==0)mm.set(key,(mm.get(key)||0n)+A[i]);
            }
            direct+=[...map.values()].reduce((s,a)=>s+a*a,0n);
            masked+=[...mm.values()].reduce((s,a)=>s+a*a,0n);
            tuples++;maskedTuples++;return;
          }
          for(let j=0;j<Qn;j++)if(!chosen.includes(j))rec([...chosen,j]);
        }
        rec([]);assert.equal(direct,J);
        assert(masked*qpow<=den*BigInt(B)*B0*(qpow+BigInt(M)*hpow));
      }
      last={X,k,mode,anchors:anchors.length,Q:Qn,H,B,M,average:Number(J)/Number(den)};
    }
  }
}
console.log(JSON.stringify({cases,pairs,ratioChecks,tuples,maskedTuples,last},null,2));
