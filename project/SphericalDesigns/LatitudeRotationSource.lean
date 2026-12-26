import SphericalDesigns.LatitudeDFTData
namespace SphericalDesigns.Construction.BoxFFT
open Real Complex Latitude.Kernel
noncomputable section
def rotCell(j:ℕ):Box:=phaseCell (2*centered j)
lemma phi_add_two (u:ℝ):phiP (u+2)=phiP u:=by rw[show u+2=u+1+1 by ring,phi_shift,phi_shift,neg_neg]
theorem exact_rotation (j:ℕ):w 10 ^ j=phiP (2*((centered j:ℚ):ℝ)):=by
 have base:w 10^j=phiP (2*((j:ℝ)/1024)):=by
  unfold w root phiP;rw[←Complex.exp_neg,←Complex.exp_nat_mul];congr 1;push_cast;norm_num;ring
 rw[base];unfold centered;split_ifs
 · push_cast;rfl
 · push_cast;rw[←phi_add_two (2*((j:ℝ)/1024-1))];congr 1;ring
theorem rotCell_sound (j:ℕ)(hj:j<1024):Holds B (rotCell j) (w 10^j):=by
 rw[exact_rotation]
 have cap:|π*(2*((centered j:ℚ):ℝ))|≤4:=by
   obtain ⟨lo,hi⟩:=cent_rng hj
   have b:|2*((centered j:ℚ):ℝ)|≤1:=by apply abs_le.mpr;constructor <;>linarith
   rw[abs_mul,abs_of_pos pi_pos];simpa using (mul_le_mul_of_nonneg_left b pi_pos.le).trans (show π*1≤4 by linarith[pi_lt_four])
 simpa only[rotCell,phiP,Rat.cast_mul,Rat.cast_ofNat] using phase_ok (x:=2*centered j) (by simpa using cap)
end
end SphericalDesigns.Construction.BoxFFT
