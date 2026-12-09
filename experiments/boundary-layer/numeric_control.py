"""Exact characteristic-root numerical control for D02 (no packages)."""
from math import sqrt, exp

def compare(e, v):
    q = sqrt(1 - 4*e)
    r_s = -2/(1+q)
    r_f = -(1+q)/(2*e)
    c_f = (r_s-v)/(r_s-r_f)
    def residuals(t):
        exact = (1-c_f)*exp(r_s*t)+c_f*exp(r_f*t)
        slow = exp(-t)*(1+e*(v+1-t))
        composite = slow-e*(v+1)*exp(-t/e)
        return abs(exact-slow), abs(exact-composite)
    mesh = [2*j/30000 for j in range(30001)] + [e]
    errors = list(map(residuals, mesh))
    return max(x for x,_ in errors), max(x for _,x in errors), residuals(e)[0]

for e in (.04, .01, .0025):
    for v in (0,-1):
        slow, composite, at_e = compare(e,v)
        print(f"ε={e} v={v:2d}: max slow/ε={slow/e:.5f}, "
              f"max slow/ε²={slow/e**2:.5f}, "
              f"max composite/ε²={composite/e**2:.5f}, "
              f"slow error at ε /ε={at_e/e:.5f}")
        assert composite < 4*e**2
        if v == 0:
            assert at_e > .3*e
        else:
            assert slow < 1.1*e**2
