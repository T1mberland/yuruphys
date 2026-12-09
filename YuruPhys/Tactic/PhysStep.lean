import Mathlib.Algebra.Module.LinearMap.Basic
import Lean

/-!
A deliberately small calculation tactic. No custom kernel, proof search over
all hypotheses, or automatic admission. Only the listed rewrites plus a
fixed algebraic simp basis are used.

This does NOT establish consistency of the supplied rules. A conditional
proof may be vacuous. Even equational reasoning with contradictory rules
can derive false equalities. See docs/PHYS_STEP.md.
-/

open Lean.Parser.Tactic in
macro "phys_step" " [" rules:simpLemma,* "]" : tactic =>
  `(tactic| (simp only [LinearMap.sub_apply, map_sub, map_add, map_neg,
      map_zero, sub_zero, zero_sub, zero_add, add_zero, sub_self,
      add_neg_cancel, neg_add_cancel, sub_add_cancel, $rules,*]; done))
