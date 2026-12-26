import SphericalDesigns.Source954.Spectrum
import SphericalDesigns.SourceJet954.Centers
namespace SphericalDesigns.Construction.BoxFFT.Mass954
open Latitude.Kernel
open Latitude.Kernel.Characteristic.Wide
noncomputable section
set_option maxHeartbeats 900000
set_option maxRecDepth 131072
def closeCenter(s:Bool)(j:ℕ):Bool:=
 let w:=Packed.word (layers s 10) (signedBin (L954.label j)).val
 let z:=L954.central s j
 decide (|w.1-1024*z.1|≤1024 ∧ |w.2-1024*z.2|≤1024)
set_option maxHeartbeats 0 in
theorem matched(s:Bool):∀j:Fin 251,closeCenter s j.val=true:=by cases s <;>decide +kernel
lemma coord_matched(a b:ℤ)(h:|a-1024*b|≤1024):|(a:ℝ)/(1024*10^12)-(b:ℝ)/10^12|≤1/10^12:=by
 have p:|(a:ℝ)-1024*(b:ℝ)|≤1024:=by exact_mod_cast h
 rcases abs_le.mp p with ⟨h1,h2⟩;apply abs_le.mpr;constructor <;>linarith only[h1,h2]
theorem true_centers_fft(s:Bool)(j:Fin 251):
 ‖Operator.physCoeff (massActual s 4) (L954.label j.val)-number (L954.central s j.val)‖<19/10^11:=by
 let k:=L954.label j.val
 have hk:|k|≤125:=by dsimp[k,L954.label];rw[abs_le];constructor <;>omega
 let r:= (signedBin k).val
 let z:= L954.central s j.val
 let a:= Packed.approx (layers s 10) r
 have h:=of_decide_eq_true (matched s j)
 change |(Packed.word (layers s 10) r).1-1024*z.1|≤1024 ∧ |(Packed.word (layers s 10) r).2-1024*z.2|≤1024 at h
 have er:=coord_matched _ _ h.1;have ei:=coord_matched _ _ h.2
 have b:=Complex.norm_le_abs_re_add_abs_im (a-number z)
 change ‖a-number z‖≤|(Packed.word (layers s 10) r).1/(1024*10^12:ℝ)-(z.1:ℝ)/10^12|+
    |(Packed.word (layers s 10) r).2/(1024*10^12:ℝ)-(z.2:ℝ)/10^12| at b
 have c:=all_mass_coefficients s k hk
 change ‖Operator.physCoeff (massActual s 4) k-a‖<187/10^12 at c
 have t:=dist_triangle (Operator.physCoeff (massActual s 4) k) a (number z)
 simp only[dist_eq_norm] at t
 change ‖Operator.physCoeff (massActual s 4) k-number z‖<19/10^11
 linarith only[t,b,er,ei,c]
#print axioms true_centers_fft
end
end SphericalDesigns.Construction.BoxFFT.Mass954
