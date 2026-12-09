import Mathlib

namespace YuruPhys.Classical.WickD15

def wick3 (v x : ℝ) : ℝ := x^3 - 3*v*x
def wick5 (v x : ℝ) : ℝ := x^5 - 10*v*x^3 + 15*v^2*x

theorem decomposition (v x : ℝ) :
    x^5 = wick5 v x + 10*v*wick3 v x + 15*v^2*x := by
  unfold wick5 wick3
  ring

-- epsilon = h^12, alpha = 11/12, so epsilon^alpha = h^11 for h > 0.
-- h^12*v = c is a stipulated exact scalar variance law, not an SPDE estimate.
theorem cubic_scaled (h v c : ℝ) (hv : h^12*v = c) :
    h * (h^11*(10*v)) = 10*c := by
  rw [← hv]
  ring

theorem linear_scaled (h v c : ℝ) (hv : h^12*v = c) :
    h^13 * (h^11*(15*v^2)) = 15*c^2 := by
  rw [← hv]
  ring

end YuruPhys.Classical.WickD15
