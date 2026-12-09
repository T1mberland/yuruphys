// Reviewer controls for a finite-pulse delta substitution.
// Run: node experiments/finite-pulse/numeric.mjs
const pi = Math.PI;
const sinc = x => x === 0 ? 1 : Math.sin(x)/x;
const rect = u => sinc(u/2)**2/(2*pi);
const sine = u => pi*sinc((u-pi)/2)**2/(pi+u)**2; // u >= 0, no singularity at pi
const cusp = x => Math.min(Math.abs(x), 1);
const smooth = x => x*x/(1+x*x);
function simpson(f,end,n) {
  const h = end/n;
  let s = f(0) + f(end);
  for (let i=1; i<n; ++i) s += (i%2 ? 4 : 2)*f(i*h);
  return s*h/3;
}
function integrate(k,f,T,n) {
  // Split at the cusp kink. All integrands are even.
  const U = 16384;
  return 2*(simpson(u=>k(u)*f(u/T),T,n/16) +
            simpson(v=>k(v+T)*f((v+T)/T),U-T,n));
}
const results = [];
for(const T of [16,64,256,1024]) {
  const r0 = integrate(rect,cusp,T,2**17), r1 = integrate(rect,cusp,T,2**18);
  const s0 = integrate(sine,cusp,T,2**17), s1 = integrate(sine,cusp,T,2**18);
  const rs = integrate(rect,smooth,T,2**18), ss = integrate(sine,smooth,T,2**18);
  const exactRectSmooth = -Math.expm1(-T)/T;
  const sineCorrelation = z => (1-z)*Math.cos(pi*z) + Math.sin(pi*z)/pi;
  const exactRepSineSmooth = Math.exp(-T) + simpson(
    u=>Math.exp(-u)*(1-sineCorrelation(u/T)), Math.min(T,40), 2**14);
  if (!(exactRectSmooth - rs >= 0 && exactRectSmooth - rs <= 4/(pi*16384)) ||
      !(Math.abs(ss - exactRepSineSmooth) < 2e-10) ||
      !(Math.abs(r0-r1) + Math.abs(s0-s1) < 2e-7)) {
    throw Error("Unexpected numerical drift at T=" + T);
  }
  results.push({T, cuspRectScaled:r1*T/Math.log(T), cuspSineScaled:s1*T,
    smoothRectScaled:exactRectSmooth*T, smoothSineScaled:ss*T*T,
    rectSmoothTailOmitted:exactRectSmooth-rs, crossCheckDifference:ss-exactRepSineSmooth});
}
console.log(JSON.stringify(results,null,2));
