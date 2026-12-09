// Reproduce: node check.mjs
let seed=240613;
function uniform() {seed=(Math.imul(1664525,seed)+1013904223)>>>0;return (seed+0.5)/2**32;}
const n=150000,tau=1,r=Math.log(2)/2;
for(const lambda of [Math.log(2),2*Math.log(2)]) {
  let click=0, first=0, next=0;
  for(let i=0;i<n;i++){
    first+=-Math.log(uniform())/lambda>tau;
    let t=0,g;
    do {g=-Math.log(uniform())/lambda;t+=g;} while(g<tau);
    click+=t;
    next+=Math.exp(-0.7*t);
  }
  const out={lambda,observedRate:n/click,liveSurvival:first/n,nextTransform:next/n};
  if(Math.abs(out.observedRate-r)>0.004 ||
     Math.abs(out.liveSurvival-Math.exp(-lambda*tau))>0.005 ||
     Math.abs(out.nextTransform-r*Math.exp(-0.7)/(0.7+r*Math.exp(-0.7)))>0.004) throw Error("check failed");
  console.log(out);
}