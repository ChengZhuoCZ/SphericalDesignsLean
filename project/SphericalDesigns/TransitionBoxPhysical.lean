import SphericalDesigns.AllTransitionImages
import SphericalDesigns.TransitionMassPhysical
namespace SphericalDesigns.Construction.Transition.Geom
open Real
open Tables
def index (i:Fin 50):Fin 26:=⟨Mass.rowIx i,Nat.lt_succ_of_le ((Mass.chosen_row i).2.2.2)⟩
/-- The physical construction admits the stated spread at every non-singleton special
latitude cell and every J-truncated shell. Only coordinate membership and original
integer count/rounding are hypotheses; no positivity, spectrum or spread assumed. -/
theorem actual_transition_geometry {i:Fin 50}{d:Fin 126}(hd:0<d.val){m X Y:ℝ}
    (inside:(atRing (grid (index i)) d).represented X Y)
    (small:d.val<21→m=(((Mass.originalMassRows[Mass.rowIx i]!).getD d.val 0:ℕ):ℝ))
    (rounded:21≤d.val→2*(Mass.period i:ℝ)^2*sin (spacing i/(4*Mass.period i))*
      sin (spacing i*(site d.val:ℝ)/Mass.period i)-adjust d.val≤m):
    let z:=X/m;let v:=Y/m;let s2:=1/4+2*v-z^2
    1/4000<s2 ∧ s2<65/100 ∧ |z|+Real.sqrt s2<(Raw.threshold d.val:ℝ):=by
  apply Raw.physical _ (all_grid (index i) d) hd inside
  · by_cases hh:d.val<21
    · simp[mass0,hh,small hh,index]
    · simp only[mass0,if_neg hh]
      exact physical_mass (Nat.le_of_lt_succ d.isLt) (rounded (by omega))
  · intro hh;simp[mass0,hh,index,small hh]
/-- Purely vertex-bound transport. The analytic interval-evaluation layer
establishes the premises about the true image and must not be omitted. -/
theorem actual_transition_box_entry (i:Fin 50)(d:Fin 126){X Y:ℝ}
    (hx:((atRing (image (index i)) d).xl:ℝ)≤10^8*X ∧ 10^8*X≤((atRing (image (index i)) d).xu:ℝ))
    (hy:((atRing (image (index i)) d).yl:ℝ)≤10^8*Y ∧ 10^8*Y≤((atRing (image (index i)) d).yu:ℝ)):
    (atRing (grid (index i)) d).represented X Y:=
  image_in_box _ _ (all_image (index i) d) hx hy
end SphericalDesigns.Construction.Transition.Geom
