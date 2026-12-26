import SphericalDesigns.Mass954.All
import SphericalDesigns.Mass954.Weights
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open SphericalDesigns.Construction.BoxFFT Real Complex Finset
noncomputable section
set_option maxHeartbeats 1400000
set_option maxRecDepth 32768
def trueVec (j:Fin 504):ℂ:=discrepancy (j.val+1)
def numVec (j:Fin 504):ℂ:=((gridWord (j.val+1):ℝ)/D:ℝ)
lemma data_error(j:Fin 504):‖trueVec j-numVec j‖≤1/(10^9:ℝ):=by
 rw[show trueVec j-numVec j=((discrepancy (j.val+1)-(gridWord (j.val+1):ℝ)/D:ℝ):ℂ) by unfold trueVec numVec; rw[Complex.ofReal_sub],Complex.norm_real,Real.norm_eq_abs]
 simpa only[D,Int.cast_pow,Int.cast_ofNat] using (actual_error (j.val+1) (by omega)).le
lemma norm_numVec :(∑j:Fin 504,‖numVec j‖)≤277:=by
 simp only[numVec,Complex.norm_real,Real.norm_eq_abs,abs_div,Int.cast_abs.symm]
 rw[←sum_div,abs_of_pos (show (0:ℤ)<D by decide),div_le_iff₀ (show (0:ℝ)<D by norm_num[D])]
 exact_mod_cast source_total
lemma norm_trueVec :(∑j:Fin 504,‖trueVec j‖)≤278:=by
 calc
  _ ≤ ∑j:Fin 504,(‖numVec j‖+1/(10^9:ℝ)):=by
   apply sum_le_sum;intro j _
   have h:=norm_sub_norm_le (trueVec j) (numVec j)
   linarith only[h,data_error j]
  _ ≤ _:=by simp only[sum_add_distrib,sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul];linarith only[norm_numVec]
def trueMass(c:Bool)(r:ℤ):ℂ:=∑j:Fin 504,Mass954.actualKernel c (r-(j.val:ℤ))*trueVec j
def numMass(c:Bool)(r:ℤ):ℂ:=∑j:Fin 504,Mass954.fftKernel c (r-(j.val:ℤ))*numVec j
/-- Uniform error in the ACTUAL mass forcing on every physical and exterior
site. The true 1009 modular Fourier series is used here; no one-sided reflected
rounding assumption or first/last index identification. -/
theorem baseline_mass(c:Bool)(r:ℤ):‖trueMass c r-numMass c r‖<71/10^9:=by
 let g:Fin 504→ℂ:=fun j=>Mass954.actualKernel c (r-(j.val:ℤ))
 let G:Fin 504→ℂ:=fun j=>Mass954.fftKernel c (r-(j.val:ℤ))
 have hf(j:Fin 504):‖g j-G j‖≤190/(10^12:ℝ):=(Mass954.actual_mass_circle _ _).le
 have h(j:Fin 504):‖g j*trueVec j-G j*numVec j‖≤ (190/10^12)*‖trueVec j‖+‖G j‖*(1/10^9):=by
   rw[show g j*trueVec j-G j*numVec j=(g j-G j)*trueVec j+G j*(trueVec j-numVec j) by ring]
   apply (norm_add_le _ _).trans
   rw[norm_mul,norm_mul]
   exact add_le_add (mul_le_mul_of_nonneg_right (hf j) (norm_nonneg _)) (mul_le_mul_of_nonneg_left (data_error j) (norm_nonneg _))
 change ‖(∑j:Fin 504,g j*trueVec j)-∑j:Fin 504,G j*numVec j‖<_
 rw[←sum_sub_distrib]
 apply lt_of_le_of_lt ((norm_sum_le _ _).trans (sum_le_sum (fun j _=>h j)))
 rw[sum_add_distrib,←mul_sum,←sum_mul]
 calc
  _ ≤ (190/10^12)*278+18*(1/10^9):=add_le_add (mul_le_mul_of_nonneg_left norm_trueVec (by norm_num)) (mul_le_mul_of_nonneg_right (fft_sum c r) (by norm_num))
  _ < _:=by norm_num
#print axioms baseline_mass
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
