const pi=Math.PI;
function factorial(k){let f=1n;for(let j=1;j<=k;j++)f*=BigInt(j);return f;}
function scaledJ1Partial(p,q,K){
  const base=4n*q*q, f=factorial(K)*factorial(K+1);
  let n=0n;
  for(let k=0;k<=K;k++) {
    const v=p**BigInt(2*k)*base**BigInt(K-k)*(f/(factorial(k)*factorial(k+1)));
    n+=(k%2===0?1n:-1n)*v;
  }
  return n;
}
// For a<4 the terms are decreasing starting at k=1.
// J1(3.8) is above its odd partial sum; J1(3.9) below its even partial sum.
if (!(scaledJ1Partial(38n,10n,11)>0n && scaledJ1Partial(39n,10n,10)<0n))
  throw Error("exact sign bracket failed");
function J(n,a){
  let t=(a/2)**n/Number(factorial(n)), sum=t;
  for(let k=1;k<=36;k++){t*=-(a*a/4)/(k*(n+k));sum+=t;}
  return sum;
}
function quad(n,a,phi){
  const N=4096; let sum=0;
  for(let k=0;k<N;k++){const t=2*pi*k/N; sum+=Math.cos(phi+a*Math.cos(t))*Math.cos(n*t);}
  return 2*sum/N;
}
let lo=3.8,hi=3.9;
for(let i=0;i<45;i++){const m=(lo+hi)/2;if(J(1,m)>0)lo=m;else hi=m;}
const a=(lo+hi)/2, phi=.73;
const rows=[.1,3.8,a,3.9].map(a=>({a,J1:J(1,a),J2:J(2,a),J3:J(3,a),
  signed:[1,2,3,4].map(n=>quad(n,a,phi)),opposite:[1,2,3,4].map(n=>quad(n,a,-phi))}));
for(const row of rows) for(let n=1;n<=4;n++){
  if(Math.abs(row.signed[n-1]-2*J(n,row.a)*Math.cos(phi+n*pi/2))>2e-13)
    throw Error("independent quadrature disagrees");
}
const focus=rows[2], c=focus.signed, repaired=Math.atan2(c[2]/(2*focus.J3),-c[1]/(2*focus.J2));
if(Math.abs(c[0])>2e-13||Math.abs(c[1]-focus.opposite[1])>2e-13||
   Math.abs(repaired-phi)>2e-13) throw Error("blind-spot or recovery test failed");
console.log(JSON.stringify({exactSignBracket:[3.8,3.9],phi,rows,repaired},null,2));
