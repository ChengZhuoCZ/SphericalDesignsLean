import Lean.Elab.SyntheticMVars
import Lean.Elab.Term
import Lean.Meta.Reduce

/-! Reuse a previously supplied natural-number literal as data.
The exported kernel proof must still check its value against the source. -/
namespace SphericalDesigns.Construction.Gram
open Lean Elab Term Meta
elab "entryNat% " arg:term:max : term => do
  let e ← elabTermEnsuringType arg (mkConst ``Nat)
  synthesizeSyntheticMVarsNoPostponing
  let q ← withTransparency .all <| whnf (← instantiateMVars e)
  match q with
  | .lit (.natVal n) => return mkRawNatLit n
  | _ => throwErrorAt arg "expected an existing numeral"

end SphericalDesigns.Construction.Gram
