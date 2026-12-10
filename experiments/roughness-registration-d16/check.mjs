// Reproduce: node check.mjs
function cross(p,h,d){
  d=Math.abs(d);h=Math.abs(h);
  if(d===0) return h**p;
  if(p===1) return Math.max(0,h-d);
  const r=h/d;
  if(r>0.25) return ((d+h)**p+Math.abs(d-h)**p)/2-d**p;
  let term=p*(p-1)*r*r/2, sum=term;
  for(let k=2;k<100;k+=2){
    term*=((p-k)*(p-k-1)/((k+1)*(k+2)))*r*r;
    const next=sum+term;
    if(next===sum) break;
    sum=next;
  }
  return d**p*sum;
}
for(const p of [0.6,1,1.4]){
  const h=1e-10;
  const raw=((1+h)**p+(1-h)**p)/2-1;
  const robust=cross(p,h,1);
  const predicted=p*(p-1)*h*h/2;
  if(p===1 ? robust!==0 : Math.abs(robust/predicted-1)>1e-12) throw Error("fixed shift test");
  if(Math.abs(cross(p,0.125,0)/0.125**p-1)>1e-14) throw Error("registered test");
  console.log({p,raw,robust,predicted});
}
let lo=0.5,hi=1;
for(let i=0;i<48;i++){let m=(lo+hi)/2;if(cross(0.6,1,m)>0)lo=m;else hi=m;}
console.log({zeroCrossing:(lo+hi)/2});
