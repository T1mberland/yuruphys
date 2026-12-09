// Run: node experiments/optimal-truncation/control.mjs
function simpson(f,a,b,n) {
  let s=f(a)+f(b);
  for(let i=1;i<n;i++) s+=(i%2?4:2)*f(a+(b-a)*i/n);
  return s*(b-a)/(3*n);
}
function remainderRatio(n,g,N) {
  // Tilt by X^(4n): y=X^2/2 is Gamma(2n+1/2,1).
  // Independently s=-n log(1-U) is unit exponential.
  const k=2*n+.5,mode=k-1,lo=Math.max(0,mode-12*Math.sqrt(k)),hi=mode+12*Math.sqrt(k);
  const weight=y=>y<=0?0:Math.exp(mode*Math.log(y/mode)-(y-mode));
  const denom=simpson(weight,lo,hi,N);
  return simpson(y=>weight(y)*simpson(
    s=>Math.exp(-s+g*y*y*Math.expm1(-s/n)),0,34,N),lo,hi,N)/denom;
}
function naive(n,g) {
  let sum=0,t=1;
  for(let j=0;j<n;j++) {
    sum+=(j%2?-t:t);
    t*=g*(4*j+1)*(4*j+3)/(4*(j+1));
  }
  const z=Math.sqrt(2/Math.PI)*simpson(x=>Math.exp(-x*x/2-g*x**4/4),0,16,8192);
  return {t,naiveDifference:Math.abs(z-sum)};
}
const rows=[];
for(const n of [20,50,100,200]) {
  const g=1/(4*n), ratio=remainderRatio(n,g,384), coarse=remainderRatio(n,g,192);
  const a=naive(n,g), stable=a.t*ratio;
  if(!(ratio >= Math.exp(-.5)/(4*(1+9*g*n)) &&
       ratio <= 1 && Math.abs(ratio-coarse) < 1e-4))
    throw Error("Remainder control mismatch at cutoff " + n);
  rows.push({n,g,ratio,differenceOnRefinement:ratio-coarse,stableRemainder:stable,
    directSubtraction:a.naiveDifference,unitRoundoff:Number.EPSILON/2});
}
console.log(JSON.stringify(rows,null,2));
