// Numeric floating-point reviewer control, not an interval proof.
// Run: node experiments/parametric-resonance/monodromy.mjs
const period = Math.PI;

function monodromy(q, d, steps) {
  let y = [1, 0, 0, 1]; // ordered as x1, x2, v1, v2
  const h = period / steps;
  const rhs = (t, [x1, x2, v1, v2]) => {
    const a = -(1 + q * d - 2 * q * Math.cos(2 * t));
    return [v1, v2, a * x1, a * x2];
  };
  const add = (x, k, a) => x.map((v, i) => v + a * k[i]);
  for (let j = 0; j < steps; j++) {
    const t = j * h;
    const k1 = rhs(t, y);
    const k2 = rhs(t + h / 2, add(y, k1, h / 2));
    const k3 = rhs(t + h / 2, add(y, k2, h / 2));
    const k4 = rhs(t + h, add(y, k3, h));
    y = y.map((v, i) => v + h * (k1[i] + 2*k2[i] + 2*k3[i] + k4[i]) / 6);
  }
  const trace = y[0] + y[3], determinant = y[0]*y[3] - y[1]*y[2];
  // The exact determinant is 1 by the Wronskian identity. Do not infer
  // boundedness at the boundary from a zero *exponential* growth rate.
  const exponent = Math.acosh(Math.max(1, Math.abs(trace)/2)) / period;
  return { trace, determinant, exponent };
}

function runControls() {
  const rows = [];
  for (const q of [0.04, 0.02, 0.01]) {
    for (const [label, d, sign] of [
      ["center", 0, -1], ["outside+", 1.2, 1], ["outside-", -1.2, 1],
      ["leadingEdge+", 1, 1], ["leadingEdge-", -1, -1],
      ["shifted+", 1-q/4, -1], ["shifted-", -1-q/4, 1],
    ]) {
      const low = monodromy(q,d,2048), high = monodromy(q,d,4096);
      const margin = high.trace + 2, change = Math.abs(low.trace-high.trace);
      if (!(Math.abs(high.determinant-1) < 1e-10) ||
          !(change < Math.abs(margin)*1e-4) || Math.sign(margin) !== sign ||
          Math.sign(low.trace + 2) !== sign)
        throw new Error("Numerical control failed: "+q+" "+label);
      rows.push({q,label,d,tracePlus2:margin,gridTraceDifference:change,
                 determinantMinus1:high.determinant-1,growthExponent:high.exponent});
    }
  }
  return rows;
}
console.log(JSON.stringify(runControls(), null, 2));
