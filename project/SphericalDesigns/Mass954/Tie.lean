import SphericalDesigns.Mass954.Data
import SphericalDesigns.Mass954.FastTie
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
noncomputable section
set_option maxHeartbeats 650000
set_option maxRecDepth 65536
/-- All q, including both exterior endpoints; symmetry failure is exactly
two units in the sum of complementary prefixes at the fixed midpoint. -/
theorem mirrored_discrepancy (q:ℕ)(hq:q≤504) :
 discrepancy q+discrepancy (504-q) = (if q=252 then -2 else 0):=by
 have z:=Fast.all_complements ⟨q,by omega⟩
 change counts q+counts (504-q)=if q=252 then 910114 else 910116 at z
 unfold discrepancy;rw[complementary q hq]
 by_cases h:q=252
 · simp only[if_pos h] at z ⊢
   have zz:(counts q:ℝ)+(counts (504-q):ℝ)=910114:=by exact_mod_cast z
   linarith
 · simp only[if_neg h] at z ⊢
   have zz:(counts q:ℝ)+(counts (504-q):ℝ)=910116:=by exact_mod_cast z
   linarith
theorem actual_central_rings : mass 251=2832 ∧ mass 252=2834 :=Fast.all_populations.1
theorem all_other_rings (j:Fin 504)(h:j.val≠251∧j.val≠252):
 mass j.val=mass (503-j.val):=by
 have e:=Fast.all_populations.2 j
 change (if j.val≠251 ∧ j.val≠252 then mass j.val=mass (503-j.val) else True) at e
 rwa[if_pos h] at e
#print axioms mirrored_discrepancy
#print axioms actual_central_rings
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
