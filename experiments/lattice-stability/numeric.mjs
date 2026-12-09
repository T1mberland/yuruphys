// Run: node experiments/lattice-stability/numeric.mjs
const rows = [];
for (const n of [32,64,128,256]) {
  const h=1/n, nu=.5, dt=nu*h, T=.75, steps=Math.round(T/dt), omega=2/h;
  let x=omega*h**3, speed=0, old=h**3, now=old*Math.cos(omega*dt);
  let max=Math.max(Math.abs(old),Math.abs(now));
  for (let i=0;i<steps;i++) {
    [x,speed]=[x+2*nu*speed,speed-2*nu*x];
    if (i>0) {
      [old,now]=[now,(2-4*nu**2)*now-old];
      max=Math.max(max,Math.abs(now));
    }
  }
  const w=omega*Math.sin(Math.PI/n), lowModeErrorOverH2=Math.abs(Math.cos(w*T)-Math.cos(2*Math.PI*T))/h**2;
  const eulerAmplification=Math.hypot(x,speed)/(omega*h**3), expected=2**(steps/2);
  if (Math.abs(eulerAmplification/expected-1)>1e-12 ||
      max/h**3>1.000001 || !(lowModeErrorOverH2>7.7 && lowModeErrorOverH2<7.8))
    throw Error("Unexpected numerical comparison at n="+n);
  rows.push({n,eulerAmplification,leapfrogMax:max/h**3,lowModeErrorOverH2});
}
console.log(JSON.stringify(rows,null,2));
