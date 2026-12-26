import SphericalDesigns.Box954.TrueZonalFixed
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset SphericalDesigns.Polar
noncomputable section
def still (j:Fin 504):LocalDirections j where
 an:=0
 ae:=0
 bn:=0
 be:=0
 zeroA:=by simp
 zeroB:=by simp
lemma still_energy(j:Fin 504):(still j).energy=0:=by simp [still,LocalDirections.energy]
/-- A genuine unconditional (but zonal-only) existence result with the exact
cardinality. No motion, interval certificates or continuous maps are premises. -/
theorem exists_distinct_zonal :
 ∃nodes:Fin (954^2)→Sphere2,Function.Injective nodes ∧
  ∀l:ℕ,0<l→l≤953→harmonicResidual nodes 0 l=0:=by
 obtain ⟨q,h⟩:=all_zonal_original (fun _ j=>still j) (fun _=>by simp only[still_energy,sum_const_zero];positivity)
   (fun _ _=>continuous_const) (fun _ _=>continuous_const) (fun _ _=>continuous_const) (fun _ _=>continuous_const)
 exact ⟨_,h⟩
#print axioms exists_distinct_zonal
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
