import sympy as s
a, b, c, e, t, z = s.symbols("a b c epsilon tau z", real=True)
x = a*s.cos(t) + e*b*(s.cos(3*t)-s.cos(t))
r = s.expand((1+e*c)*s.diff(x,t,2) + x + e*x**3)
r1 = s.expand(s.expand_trig(r.coeff(e,1)).subs(s.cos(t),z))
print("first-order residual:", s.collect(r1,z))
print("harmonic cancellation for a ≠ 0:", s.solve(s.Poly(r1,z).all_coeffs(),(b,c)))
print("resonant coefficient after omitting frequency correction:",
     s.expand(r1.subs(c,0)).coeff(z,1) + s.Rational(3,4)*r1.coeff(z,3))
assert s.simplify(r1.subs({b:a**3/32,c:3*a*a/4})) == 0
