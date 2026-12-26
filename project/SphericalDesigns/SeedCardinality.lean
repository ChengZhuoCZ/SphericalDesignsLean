import SphericalDesigns.SeedPointSeparation
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.BigOperators.Fin
namespace SphericalDesigns.Polar
open SphereCert.Geometry
noncomputable section
lemma seed_count {t:ℕ}{gs:List Ring}(h:verifyGeometry t gs=true):
    Fintype.card (SeedIndex gs)=(t+1)^2:=by
  change Fintype.card ((i:Fin gs.length) × (Fin gs[i].q ⊕ Fin gs[i].r))=_
  rw[Fintype.card_sigma];simp only[Fintype.card_sum,Fintype.card_fin]
  rw[←Fin.sum_ofFn]
  have eq:List.ofFn (fun i:Fin gs.length=>gs[i].q+gs[i].r)=gs.map (fun g=>g.q+g.r):=by
    apply List.ext_getElem
    · simp
    · intros;simp
  rw[eq]
  exact (verified_properties h).1.2.2
/-- A C certificate gives a *specific* labelled collection of exactly L²
distinct original sphere points and a quantitative separation in chord
distance. Equality of the count by itself was not used as injectivity. -/
noncomputable def labelledSeed {t:ℕ}{gs:List Ring}(h:verifyGeometry t gs=true):
    Fin ((t+1)^2)→Sphere2:=fun i=>seedPoint gs ((Fintype.equivFinOfCardEq (seed_count h)).symm i)
theorem labelled_seed_separated {t:ℕ}{gs:List Ring}(h:verifyGeometry t gs=true)
    {i j:Fin ((t+1)^2)}(ne:i≠j):
    2*((21:ℝ)/200/((t+1:ℕ):ℝ))<dist (labelledSeed h i) (labelledSeed h j):=by
  apply verified_seed_margin h
  exact (Fintype.equivFinOfCardEq (seed_count h)).symm.injective.ne ne
end
end SphericalDesigns.Polar
