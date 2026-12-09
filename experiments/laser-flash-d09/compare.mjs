const ts=[0.1,0.03,0.01,0.001,0.0001];
function cosine(t){
  let ans=1;
  for(let n=1;;n++){
    const term=2*Math.exp(-(Math.PI**2)*n*n*t);
    ans+=(n%2===0?1:-1)*term;
    if(term<1e-17) return ans;
  }
}
function images(t){
  let rel=1;
  for(let k=1;;k++){
    const term=Math.exp(-k*(k+1)/t);
    rel+=term;
    if(term<1e-17) break;
  }
  const log=Math.log(2)-0.5*Math.log(Math.PI*t)-1/(4*t)+Math.log(rel);
  return {exactLogRepresentation:log, value:Math.exp(log)};
}
const rows=ts.map(t=>({t,spectral:cosine(t),...images(t)}));
console.log(JSON.stringify(rows,null,2));
if(Math.abs(rows[0].spectral-rows[0].value)>1e-14 ||
   !(rows[3].value>0 && rows[3].value<1e-100) ||
   !(rows[4].value===0 && Number.isFinite(rows[4].exactLogRepresentation)))
  throw Error('invalid laser-flash regression');
