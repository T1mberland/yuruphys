function direct(x){
  const q=Math.exp(-x), eq=2*(x-1+q)/(x*x);
  return [eq, eq-((1-q)/x)**2];
}
function stable(x,n=2048){
  let se=0,sc=0;
  for(let k=0;k<=n;k++){
    const v=k/n, w=k===0||k===n?1:k%2?4:2, d=-Math.expm1(-x*v);
    se+=w*2*(1-v)*Math.exp(-x*v);
    sc+=w*2*d*d/x;
  }
  return [se/(3*n),sc/(3*n)];
}
const rows=[1,1e-3,1e-6,1e-8,1e-12].map(x=>({x,direct:direct(x),stable:stable(x),smallX:[1,2*x/3]}));
console.log(JSON.stringify(rows,null,2));
for(const row of rows.slice(-3)){
  if(Math.abs(row.stable[0]-1)>1e-6 || Math.abs(row.stable[1]/row.smallX[1]-1)>1e-6)
    throw Error("short-window limits not reproduced");
}
if(Math.abs(rows[0].direct[1]-rows[0].stable[1])>1e-12) throw Error("moderate x mismatch");
