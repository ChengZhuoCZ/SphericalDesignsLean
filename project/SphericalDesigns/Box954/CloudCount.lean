import SphericalDesigns.Box954.CloudVertices
import SphericalDesigns.Mass954.Seed
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
noncomputable section
theorem actual_vertices : Fintype.card CloudVertex = 954^2 := by
 rw[Fintype.card_sigma]
 change (∑i:Fin 504,Fintype.card (Fin (firstSize i) ⊕ Fin (secondSize i)))=_
 simp only[Fintype.card_sum,Fintype.card_fin,fun i:Fin 504=>(actual_split i).1]
 rw[Fin.sum_univ_eq_sum_range mass]
 exact correct_population
noncomputable def numberedVertex:Fin (954^2) ≃ CloudVertex:=
 (Fintype.equivFinOfCardEq actual_vertices).symm
theorem numbered_motion (u:(j:Fin 504)→VertexAt j→ℝ)
 (band:∀j i,|u j i|≤(Transition.Geom.Raw.threshold (distIx j).val:ℝ))
 (w:CloudVertex→Ambient)(ortho:∀i,inner ℝ (seed954 u i).val (w i)=0)
 (small:∀i,‖w i‖≤85/1000/954):
 Function.Injective (fun i:Fin (954^2)=>exponential (seed954 u (numberedVertex i)) (w (numberedVertex i)) (ortho _)) :=
 (moved_vertices_injective u band w ortho small).comp numberedVertex.injective
#print axioms actual_vertices
#print axioms numbered_motion
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
