const nu=2/3, tc=Math.asin(nu), c=Math.sqrt(1-nu*nu), k=Math.sqrt(2*nu*c)/c;
function read(d, stable){
  const th=tc+d, a=Math.cos(th);
  const q=stable ? Math.sin(2*tc+d)*Math.sin(-d) : nu*nu-Math.sin(th)**2;
  if(q >= 0){
    const x=Math.sqrt(q)/a;
    return [stable ? 4*x/(1+x)**2 : 1-((1-x)/(1+x))**2,0];
  }
  return [0,-2*Math.atan(Math.sqrt(-q)/a)];
}
let results=[];
for (const h of [1e-4,1e-8,1e-12,1e-16,1e-18]){
  const row={h, directLoss:read(-h,false)[0]/(4*k*Math.sqrt(h)), stableLoss:read(-h,true)[0]/(4*k*Math.sqrt(h)),
  directPhase:read(h,false)[1]/(-2*k*Math.sqrt(h)), stablePhase:read(h,true)[1]/(-2*k*Math.sqrt(h))};
  results.push(row);
}
console.log(JSON.stringify(results,null,2));
if(tc+1e-18!==tc || tc-1e-18!==tc) throw Error("This fixture expects binary64 inputs");
if(read(1e-18,false).some((a,i)=>!Object.is(a,read(-1e-18,false)[i]))) throw Error("Expected a lost detuning");
if(results.slice(1).some(z=>Math.abs(z.stableLoss-1)>0.001 || Math.abs(z.stablePhase-1)>0.001)) throw Error("Unexpected stable loss/phase error");
