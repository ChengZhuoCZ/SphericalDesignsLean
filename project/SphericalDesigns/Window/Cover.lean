import SphericalDesigns.Window.Invariant
import SphericalDesigns.Multipliers.Ledger
import SphericalDesigns.Dual.Verified
import SphericalDesigns.Manuscript

/-! Assemble the two groups of arithmetical checks separately. The
transfer, signed estimates and joint fixed point are analytic. -/
namespace SphericalDesigns.Construction.Window
open Counts Multipliers

def Coverage := ∀ i : Fin 26, i.val < 25 →
  ∃ W p, Tables i (ledger i) W p

theorem of_cell {L n : ℕ} {i : Fin 26} (big : 1000 ≤ L) (g : Grid L n i) (hi : i.val < 25)
    {W p} (h : Tables i (ledger i) W p) (m : Arc.Matrices) :
    HasSquareDesign (L-1) :=
  Context.design ⟨h,g,big,hi,certified g big hi⟩ m Dual.verified

theorem of_checks (t : ℕ) (ht : 999 ≤ t) (cover : Coverage) (m : Arc.Matrices) :
    HasSquareDesign t := by
  have big : 1000 ≤ t+1 := by omega
  obtain ⟨n,i,g,_,h⟩ := has_grid (t+1) (by omega)
  obtain ⟨W,p,e⟩ := cover i (h big).1
  exact of_cell big g (h big).1 e m

end SphericalDesigns.Construction.Window
