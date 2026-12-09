// Reproduce: node weak-history.mjs
import { scaled } from "./check.mjs";
function response(b, t, i, n) {
  let sum = 0;
  for (let j = 0; j < n; j++) {
    const u = b*Math.tan(Math.PI*((j+0.5)/n-0.5));
    const q = Math.hypot(2,u);
    const y = u < 0 ? 2/(q-u) : (q+u)/2;
    const x = y*y;
    const r = x === 0 ? 1 : -Math.expm1(-x)/x;
    const f = 2/Math.PI*(x/(1+x))*Math.exp(-(t-i)*x)*(i===1 ? r : -x*r*r);
    sum += f;
  }
  return sum*Math.PI/n;
}
for(const i of [1,2]){
  const t=8,b=1e-12;
  const ref=Math.exp(-t)*(i===1 ? Math.expm1(1) : -(Math.expm1(1)**2));
  const i1=response(b,t,i,4096), i2=response(b,t,i,8192);
  const fixed=scaled(b,t,i,4096)/t**(i+0.5);
  if(Math.abs(i2/ref-1)>1e-4 || Math.abs(i1/i2-1)>1e-4 || Math.abs(fixed/ref)>0.1) throw Error("test failed");
  console.log({pulse:i,fixed,transformed:i2,noHistory:ref});
}