// Reproduce: node check.mjs
export function scaled(b, t, pulse, n) {
  const L = t - pulse;
  if (!(L > 0 && b > 0 && (pulse === 1 || pulse === 2) && n % 2 === 0)) throw Error("bad input");
  const dz = 12 / n;
  let acc = 0;
  for (let i = 0; i <= n; i++) {
    const z = dz*i, z2=z*z, x=z2/L;
    const r = x === 0 ? 1 : -Math.expm1(-x)/x;
    const den = (1-x)**2 + b*b*x;
    const y = 2*b/Math.PI * z2*Math.exp(-z2)/den * (pulse===1 ? r : -z2*r*r);
    acc += (i===0||i===n ? 1 : i%2===0 ? 2 : 4)*y;
  }
  return acc*dz/3*(t/L)**(pulse+0.5);
}
const rows=[];
for(const b of [0.25,1,3]) for(const t of [1e2,1e4,1e6]) for(const pulse of [1,2]) {
  const val=scaled(b,t,pulse,4096), prior=scaled(b,t,pulse,2048);
  const limit=b/Math.sqrt(Math.PI)*(pulse===1 ? 0.5 : -0.75);
  rows.push({b,t,pulse,scaled:val,limit,gridDifference:Math.abs(val-prior)});
  if (!(Math.abs(val-prior)<5e-8 && Math.sign(val)===Math.sign(limit))) throw Error("check failed");
  if(t===1e6 && Math.abs(val/limit-1)>3e-5) throw Error("wrong limiting coefficient");
}
console.table(rows);
