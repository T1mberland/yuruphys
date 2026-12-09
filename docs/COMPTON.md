# Tree-level Compton Ward identities (M1.1)

This is a conditional algebraic calculation, not a definition of QED.
The implementation is [ComptonWard.lean](../YuruPhys/Examples/ComptonWard.lean).
It uses Mathlib's ordinary linear maps; it does not construct gamma matrices,
spinors, propagators, the S-matrix or a path integral.

## Conventions

Incoming electron p, outgoing electron p', incoming photon k, outgoing photon k'.
Momentum conservation: p+k=p'+k'. Write D(q)=slash(q)-m I and

- D_in = D(p), D_out = D(p')
- D_s = D(p+k) = D(p'+k')
- D_u = D(p-k') = D(p'-k)
- S_s and S_u denote the corresponding inverse operators, away from poles.
- E and F denote the incoming and outgoing (conjugated, when relevant)
  slashed polarizations.
- u is the incoming spinor; bra is the linear functional corresponding to
  the outgoing adjoint spinor.

Suppress the common coupling and overall phase. The stripped amplitude is

    A(E,F) = bra (F (S_s (E u))) + bra (E (S_u (F u))).

This notation is function application, with order preserved. The physical
case uses complex scalars; the Lean identities hold for any commutative ring
and module. Linearity of the slash map and momentum conservation give the
following equalities, which are premises rather than derived physics laws.

## Incoming polarization replacement

K=slash(k)=D_s-D_in=D_out-D_u.
Assume S_s D_s=I, D_u S_u=I, D_in u=0, bra D_out=0.
The two contributions are

    bra F S_s K u = bra F S_s D_s u - bra F S_s D_in u
                   = bra F u
    bra K S_u F u = bra D_out S_u F u - bra D_u S_u F u
                   = -bra F u.

The sum is zero. The exact inverse sides matter; no operators commute.

## Outgoing polarization replacement

K'=slash(k')=D_s-D_out=D_in-D_u.
Assume D_s S_s=I, S_u D_u=I and the same on-shell equations.

    bra K' S_s E u = bra D_s S_s E u - bra D_out S_s E u
                    = bra E u
    bra E S_u K' u = bra E S_u D_in u - bra E S_u D_u u
                    = -bra E u.

Again the sum is zero.

Each channel proof uses a two-step Lean calc block, with standard simp/map_sub
rewrites for linearity, inverse and on-shell premises. The two main theorems
expose the exact six physical premises each. Automated rule ledgers and
shorter custom tactics are deliberately deferred to #6 and #7.

## Negative regression

Replacing the plus between the diagrams by minus is not generally valid
under these assumptions. The Lean theorem wrongSign_counterexample exhibits
a scalar algebraic instance with D_in=D_out=0, D_s=S_s=I, D_u=S_u=-I,
K=F=I, u=1 and bra=I. All incoming premises hold, the correct amplitude is
zero, and the wrong-sign amplitude is 2. This is a test of the algebra,
not a claim about a physical spinor representation.

## Run

    lake exe cache get
    lake build
    lake env lean Audit.lean

Mathlib is pinned at v4.36.0, matching Lean. It is added for reusable,
typed linear algebra and algebra tactics, not for foundational physics.
The imports are targeted. The Lake manifest is pinned to the upstream
tag's exact transitive revisions.

## Status and limits

No pole prescription, on-shell spinor existence, momentum realization,
or analytic statement is proved. The calculation is conditional on the
specified typed formulas. Check the CI for actual compilation and axiom
audit status; the first draft was authored without a local Lean runtime.
