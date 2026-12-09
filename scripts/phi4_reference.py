"""Independent exact-arithmetic oracle; not an analytic or Lean proof."""
from fractions import Fraction
from math import factorial, prod


def gaussian_moment(n: int) -> int:
    if n < 0:
        raise ValueError("moment index must be nonnegative")
    return 0 if n % 2 else prod(range(1, n, 2))


def unnormalized(n: int, order: int) -> list[Fraction]:
    if order < 0:
        raise ValueError("order must be nonnegative")
    return [Fraction((-1)**k * gaussian_moment(n + 4*k), 4**k * factorial(k))
            for k in range(order + 1)]


def moment(n: int, order: int) -> list[Fraction]:
    z = unnormalized(0, order)
    num = unnormalized(n, order)
    result = []
    for k, coefficient in enumerate(num):
        result.append((coefficient - sum(z[j]*result[k-j] for j in range(1, k+1))) / z[0])
    return result


if __name__ == "__main__":
    print("m_2(g) coefficients, g^0 through g^5:", [str(x) for x in moment(2, 5)])
