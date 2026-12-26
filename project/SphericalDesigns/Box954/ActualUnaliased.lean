import SphericalDesigns.Box954.PhysicalIsolated
import SphericalDesigns.Mass954.IsolatedCount
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset FiniteBand
set_option maxRecDepth 32768
set_option maxHeartbeats 0
lemma original_center_pop(j:Fin 504)(hl:198≤j.val)(hh:j.val≤305):1339≤firstSize j ∧ 1339≤secondSize j:=concrete_center_pop j hl hh
/-- In each of 108 actual central groups, both polygons have the unit
coefficient for **both signs** of every physical m=1,…,385. -/
theorem overlap_all385 (j:Fin 504)(h:198≤j.val)(u:j.val≤305)(x:Fin 953⊕Fin 953)(hm:|positions x|≤385):
 x∈isolatedSet 953 (firstSize j) ∧ x∈isolatedSet 953 (secondSize j):=by
 have ab:=original_center_pop j h u
 simp only[isolatedSet,mem_filter,mem_univ,true_and];omega
#print axioms concrete_multi_count
#print axioms overlap_all385
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
