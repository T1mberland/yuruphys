// Run: node experiments/drag-impulse/run.mjs
const profiles = [
  ["box", s=>1, a=> -Math.expm1(-a)/a],
  ["late", s=>2*s, a=>2*(a+Math.expm1(-a))/(a*a)],
  ["early", s=>2*(1-s), a=>2*(1-(1+a)*Math.exp(-a))/(a*a)],
];
const results = [];
for (const a of [.005,.2,1,4,16,64]) {
  for (const [profile,phi,exact] of profiles) {
    const n=4096, h=1/n;
    const rhs=(s,x)=>[phi(s)-a*x,phi(s)*x,a*x*x];
    let u=0,W=0,Q=0;
    for (let j=0;j<n;j++) {
      const s=j*h, k1=rhs(s,u), k2=rhs(s+h/2,u+h*k1[0]/2);
      const k3=rhs(s+h/2,u+h*k2[0]/2), k4=rhs(s+h,u+h*k3[0]);
      const k=k1.map((v,i)=>h*(v+2*k2[i]+2*k3[i]+k4[i])/6);
      u+=k[0]; W+=k[1]; Q+=k[2];
    }
    const releaseError=Math.abs(u-exact(a)), balanceError=Math.abs(W-Q-u*u/2);
    if (!(releaseError < 1e-9 && balanceError < 1e-9 && u>0 && u<1 && W>Q))
      throw Error("Control mismatch "+a+" "+profile);
    results.push({a,profile,release:u,work:W,heatDuringPulse:Q,releaseError,balanceError});
  }
  const [box,late,early]=results.slice(-3).map(row=>row.release);
  if (!(early < box && box < late)) throw Error("Ordering mismatch "+a);
}
console.log(JSON.stringify(results,null,2));
