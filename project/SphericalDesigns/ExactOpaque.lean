import Lean
open Lean Meta Elab Tactic
/-- This tactic asks Lean's kernel, not the elaborator's expensive
definitional-equality search, to check an already completely typed term.
There is no elimination, evaluation, or assertion of any fact here. -/
elab "term_without_expected " t:term : tactic => withMainContext do
  let e ← Term.elabTerm t none
  Term.synthesizeSyntheticMVarsNoPostponing
  let e ← instantiateMVars e
  if e.hasMVar then throwError "incomplete term"
  let g ← getMainGoal
  g.assign e
  replaceMainGoal []
