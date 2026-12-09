import Lean
import Lean.Meta.LitValues
import Lean.Util.CollectAxioms

/-!
# Conservative assumption ledger

Read actual theorem types and transitive global axiom dependencies.
This command does not check the truth of physical hypotheses or solve
general consistency. The diagnostics cover only explicit False and
direct conflicting standard Nat/Int literal equalities.
-/

open Lean Meta Elab Command

namespace YuruPhys.Reporting

private structure LiteralClaim where
  subject : Expr
  value : Int
  premise : String

/-- Only recognize standard literals at the concrete type Nat or Int.
The definitional check avoids treating nonstandard numeral instances as
ordinary integer/natural literals. -/
private def literalValue (ty e : Expr) : MetaM (Option Int) := do
  if ty.isConstOf ``Nat then
    if let some n ← getNatValue? e then
      if ← isDefEq e (toExpr n) then
        return some (Int.ofNat n)
  if ty.isConstOf ``Int then
    if let some n ← getIntValue? e then
      if ← isDefEq e (toExpr n) then
        return some n
  return none

private def inspectPremise (name : String) (p : Expr) :
    MetaM (Option LiteralClaim × Array String) := do
  let p := p.consumeMData
  if p.isConstOf ``False then
    return (none, #[s!"{name}: explicit False premise"])
  let args := p.getAppArgs
  if !p.getAppFn.isConstOf ``Eq || args.size != 3 then
    return (none, #[])
  let ty := args[0]!
  let lhs := args[1]!.consumeMData
  let rhs := args[2]!.consumeMData
  let a ← literalValue ty lhs
  let b ← literalValue ty rhs
  match a, b with
  | some a, some b =>
    if a != b then
      return (none, #[s!"{name}: distinct standard literals {a} = {b}"])
    else
      return (none, #[])
  | none, some b => return (some ⟨lhs, b, name⟩, #[])
  | some a, none => return (some ⟨rhs, a, name⟩, #[])
  | none, none => return (none, #[])

private def allowedAxiom (n : Name) : Bool :=
  n == ``propext || n == ``Classical.choice || n == ``Quot.sound

private def makeReport (name : Name) (type : Expr) (domain source : String)
    (axioms : Array Name) (unfoldHead : Option Name) : MetaM Json := do
  let statement := (← ppExpr type).pretty
  let inspect (xs : Array Expr) (target : Expr) : MetaM Json := do
    let mut binders : Array Json := #[]
    let mut premises : Array Json := #[]
    let mut claims : Array LiteralClaim := #[]
    let mut conflicts : Array String := #[]
    for x in xs do
      let d ← x.fvarId!.getDecl
      let prop ← isProp d.type
      let nm := d.userName.toString
      let entry := Json.mkObj [
        ("index", toJson binders.size),
        ("name", .str nm),
        ("type", .str (← ppExpr d.type).pretty),
        ("role", .str (if prop then "premise" else "parameter"))]
      binders := binders.push entry
      if prop then
        premises := premises.push entry
        let (claim, problems) ← inspectPremise nm d.type
        conflicts := conflicts ++ problems
        if let some c := claim then
          for prev in claims do
            if c.subject == prev.subject && c.value != prev.value then
              conflicts := conflicts.push
                s!"{prev.premise} and {c.premise}: same expression has distinct standard literals {prev.value} and {c.value}"
          claims := claims.push c
    let axiomOK := axioms.all allowedAxiom
    let status := if !axiomOK then "unapproved_axioms"
      else if !conflicts.isEmpty then "conditional_conflict_detected"
      else if premises.isEmpty then "no_proposition_premises"
      else "conditional"
    return Json.mkObj [
      ("schema_version", toJson (1 : Nat)),
      ("theorem", .str name.toString),
      ("theorem_type", .str statement),
      ("domain", .str domain),
      ("source", .str source),
      ("binders", .arr binders),
      ("declared_premises", .arr premises),
      ("conclusion", .str (← ppExpr target).pretty),
      ("dependency_policy", .str (if unfoldHead.isSome then "conservative_one_named_outer_definition"
        else "conservative_all_outer_proposition_binders")),
      ("axioms", .arr (axioms.map fun a => .str a.toString)),
      ("axiom_policy_passed", .bool axiomOK),
      ("inference_status", .str (if axiomOK then "kernel_checked" else "unapproved_axioms")),
      ("result_status", .str status),
      ("premise_status", .str (if premises.isEmpty then "none_declared" else "not_independently_verified")),
      ("consistency_status", .str (if conflicts.isEmpty then "not_assessed" else "known_conflict")),
      ("conflicts", .arr (conflicts.map Json.str))]

  let reportType ← match unfoldHead with
    | none => pure type
    | some head => do
      unless type.getAppFn.isConstOf head do
        throwError m!"requested outer definition {head} does not match theorem type{indentExpr type}"
      withTransparency .default do
        let some body ← unfoldDefinition? type
          | throwError m!"cannot unfold requested outer definition {head}"
        pure body
  forallTelescope reportType inspect

private def reportDecl (name : Name) (domain source : String) (unfoldHead : Option Name) :
    CommandElabM Unit := do
  let .thmInfo info ← getConstInfo name
    | throwError "physics report requires a fully qualified theorem name"
  let axioms ← collectAxioms name
  let report ← liftTermElabM <| makeReport name info.type domain source axioms unfoldHead
  logInfo m!"YURUPHYS_REPORT {report.compress}"

/-- Emit one JSON record for a fully qualified theorem name.
Domain and provenance are user annotations, not verified facts.
All outer proposition binders are listed, whether or not the proof uses them. -/
elab "#phys_report " decl:ident " domain " d:str " source " src:str : command =>
  reportDecl decl.getId d.getString src.getString none

/-- Unfold one explicitly named outer definition, then inspect its
outer proposition binders without further reduction. This preserves
nested conclusions, including negation, and leaves the original theorem
type unchanged in the report. -/
elab "#phys_report_unfold " decl:ident " via " wrapper:ident " domain " d:str " source " src:str : command =>
  reportDecl decl.getId d.getString src.getString (some wrapper.getId)

end YuruPhys.Reporting
