import SphericalDesigns.Joint954.Y00
import SphericalDesigns.Joint954.Y01
import SphericalDesigns.Joint954.Y02
import SphericalDesigns.Joint954.Y03
import SphericalDesigns.Joint954.Y04
import SphericalDesigns.Joint954.Y05
import SphericalDesigns.Joint954.Y06
import SphericalDesigns.Joint954.Y07
import SphericalDesigns.Joint954.Y08
import SphericalDesigns.Joint954.Y09
import SphericalDesigns.Joint954.Y10
import SphericalDesigns.Joint954.Y11
import SphericalDesigns.Joint954.Y12
import SphericalDesigns.Joint954.Y13
import SphericalDesigns.Joint954.Y14
import SphericalDesigns.Joint954.ReflectedCrop
import SphericalDesigns.Box954.Tail
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Real Complex Kernel.Characteristic.Direct954 Joint954
noncomputable section
set_option maxRecDepth 65536
lemma all_closed_pairs(c:Bool)(n:Fin 15):∀j:Fin 126,paired c n.val j.val:=by
  fin_cases n
  · exact reflect0 c
  · exact reflect1 c
  · exact reflect2 c
  · exact reflect3 c
  · exact reflect4 c
  · exact reflect5 c
  · exact reflect6 c
  · exact reflect7 c
  · exact reflect8 c
  · exact reflect9 c
  · exact reflect10 c
  · exact reflect11 c
  · exact reflect12 c
  · exact reflect13 c
  · exact reflect14 c

lemma edge_bound (c:Bool)(n:Fin 15)(u:Fin 2):
 ‖closedQ c n (250*u.val)‖ ≤ (edgeCap n:ℝ):=by
 have h:=boundaryCap n (⟨if c then 0 else 1,by cases c <;>decide⟩:Fin 2) u
 have t:((cf c n.val (250*u.val)).natAbs:ℤ) ≤ edgeCaps[n.val]!:=by
   cases c
   · change ((ks[30*(250*u.val)+0+n.val]!).natAbs:ℤ)≤_
     change absI (ks[30*(250*u.val)+(1-1)*15+n.val]!)≤_ at h
     exact h
   · change ((ks[30*(250*u.val)+15+n.val]!).natAbs:ℤ)≤_
     change absI (ks[30*(250*u.val)+(1-0)*15+n.val]!)≤_ at h
     exact h
 simp only[closedQ,norm_div,edgeCap,Rat.cast_div,Rat.cast_intCast,Rat.cast_pow,Rat.cast_ofNat]
 have ho:‖(cf c n.val (250*u.val):ℂ)‖≤(edgeCaps[n.val]!:ℝ):=by
   rw[Complex.norm_intCast];exact_mod_cast t
 norm_num only[norm_pow,Complex.norm_ofNat];exact div_le_div_of_nonneg_right ho (by positivity)
/-- Valid for the actual half-open Fourier bank (its two excluded endpoint
samples need not agree), with the same budget reserved in the full tail. -/
theorem reflected_window (c:Bool)(n:Fin 15)(v:ℕ→ℂ)
 (b₀:‖v 0‖≤(normCap n:ℝ))(b₁:‖v 250‖≤(normCap n:ℝ)):
 ‖(∑i∈range 250,closedQ c n i*v i)-
 (phase c n.val:ℂ)*(∑i∈range 250,closedQ c n i*v (250-i))‖≤(reflectCharge n:ℝ):=by
 have t:=reflected_error (all_closed_pairs c n) v b₀ b₁ (edge_bound c n 0) (edge_bound c n 1)
 have h:(∑i∈range 250,closedQ c n (249-i)*v (i+1))=∑i∈range 250,closedQ c n i*v (250-i):=by
   conv_rhs => rw[←Finset.sum_range_reflect (fun i=>closedQ c n i*v (250-i)) 250]
   apply sum_congr rfl;intro i hi;have ii:=mem_range.mp hi
   have x:250-(250-1-i)=i+1:=by omega
   rw[x]
 simp only [reflectCharge,Rat.cast_mul,Rat.cast_ofNat]
 simpa only[h] using t
#print axioms reflected_window
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
