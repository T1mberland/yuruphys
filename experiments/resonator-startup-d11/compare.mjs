const period=2*Math.PI;
function predict(g,n){
  const t=period*n,s=g*t,w=Math.sqrt(1-g*g),d=t*g*g/(1+w);
  const err=Math.exp(-s)*(2*Math.sin(d/2)**2+g/w*Math.sin(d));
  const bound=Math.exp(-s)*(d*d/2+g/w*d);
  return {y:-Math.expm1(-s)+err, envelope:-Math.expm1(-s),bound,t,s};
}
function rk(g,t,maxStep){
  let x=0,v=0;
  const N=Math.max(1,Math.ceil(t/maxStep)),h=t/N;
  const Acc=(t,x,v)=>Math.sin(t)-x-2*g*v;
  for(let i=0;i<N;i++) {
    const T=i*h,k1=v,l1=Acc(T,x,v);
    const k2=v+h*l1/2,l2=Acc(T+h/2,x+h*k1/2,k2);
    const k3=v+h*l2/2,l3=Acc(T+h/2,x+h*k2/2,k3);
    const k4=v+h*l3,l4=Acc(T+h,x+h*k3,k4);
    x+=h/6*(k1+2*k2+2*k3+k4);v+=h/6*(l1+2*l2+2*l3+l4);
  }
  return -2*g*x;
}
const cases=[[.1,3],[.03,3],[.005,3],[.001,3]];
for(const g of [.1,.03,.005,.001]) for(const s of [.5,1,3]) cases.push([g,Math.round(s/(g*period))]);
const rows=cases.map(([g,n])=>{const a=predict(g,n),one=rk(g,a.t,.04),two=rk(g,a.t,.02);
  if(Math.abs(a.y-a.envelope)>a.bound+2e-15 ||
     Math.abs(a.y-two)>2e-7 || Math.abs(two-one)>3e-6) throw Error("comparison failure");
  return {g,n,s:a.s,exact:a.y,steady:1,envelope:a.envelope,bound:a.bound,
    rk4:two,refinementDifference:Math.abs(two-one)};
});
console.log(JSON.stringify(rows,null,2));
