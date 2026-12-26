import SphericalDesigns.Source954.FullMass
import SphericalDesigns.LatitudeFFTPrecision
import SphericalDesigns.LatitudeMassPhysicalTail
namespace SphericalDesigns.Construction.BoxFFT.Mass954
open Real Complex SphereCert.Support Latitude.Kernel
noncomputable section
set_option maxHeartbeats 650000
def signedBin(k:ℤ):Fin 1024:=⟨(k%1024).toNat,by omega⟩
/-- The actual +i Fourier series coefficient, not just a finite sampled transform.
The BigInteger inputs originate in the article's rational pitch (1009/954), its
trigonometric two-component mass source, and the actual beta transition polynomial. -/
theorem all_mass_coefficients(s:Bool)(k:ℤ)(hk:|k|≤125):
 ‖Operator.physCoeff (massActual s 4) k-Packed.approx (layers s 10) (signedBin k).val‖<187/10^12:=by
 let j:=signedBin k
 have p:=full_mass_dft s j
 have q:=Packed.normalized_error (layers s 10) j.val _ p
 have congru:(1024:ℤ)∣k-(j.val:ℤ):=by dsimp[j,signedBin];omega
 have same:=Operator.sample_mod (massCont s 4) (Operator.absolute (fun l hl=>Operator.actual_mass_decay s 4 hl)) congru
 have tail:=Operator.actual_mass_accuracy s 4 k hk
 rw[same] at tail;rw[norm_sub_rev] at tail
 calc
  _ ≤ ‖Operator.physCoeff (massActual s 4) k-Operator.sample (massActual s 4) (massCont s 4) 1024 (j:ℤ)‖+
   ‖Operator.sample (massActual s 4) (massCont s 4) 1024 (j:ℤ)-Packed.approx (layers s 10) j.val‖:=by
     simpa only[dist_eq_norm] using dist_triangle (Operator.physCoeff (massActual s 4) k) (Operator.sample (massActual s 4) (massCont s 4) 1024 (j:ℤ)) (Packed.approx (layers s 10) j.val)
  _ < _:=by linarith only[q,tail]
#print axioms all_mass_coefficients
end
end SphericalDesigns.Construction.BoxFFT.Mass954
