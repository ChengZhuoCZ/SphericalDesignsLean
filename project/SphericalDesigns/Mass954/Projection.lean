import SphericalDesigns.Mass954.Convolution
import SphericalDesigns.Mass954.Cyclic
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open SphericalDesigns.Construction.BoxFFT Real Complex Finset
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 1100000
/-- Exact binding of the signed cyclic integer certificate to the true real
physical equation, not an assumed parity or Fourier sign convention. -/
theorem num_re(c:Bool)(P:ℕ)(pass:numProductCheck c P)(r:ℤ):
 (numMass c r).re=(cyclic P r:ℝ)/(1024*10^12*10^9):=by
 rw[fold_physical c P pass r];unfold numMass
 rw[Complex.re_sum];push_cast
 simp_rw[Complex.mul_re];simp only[numVec,Complex.ofReal_im,Complex.ofReal_re,mul_zero,sub_zero]
 rw[sum_div];apply sum_congr rfl;intro j _
 unfold Mass954.fftKernel Packed.approx;dsimp only;unfold D;ring
theorem true_forcing(c:Bool)(P:ℕ)(pass:numProductCheck c P)(r:ℤ):
 |(trueMass c r).re-(cyclic P r:ℝ)/(1024*10^12*10^9)|<71/10^9:=by
 rw[←num_re c P pass r]
 exact (Complex.abs_re_le_norm (trueMass c r-numMass c r)).trans_lt (baseline_mass c r)
theorem true_forcing_rounded(c:Bool)(P:ℕ)(pass:numProductCheck c P)(r z:ℤ)
 (prox:|cyclic P r-1024*10^9*z|≤512*10^9):
 |(trueMass c r).re-(z:ℝ)/10^12|<72/10^9:=by
 have e:=true_forcing c P pass r
 have zz:|(cyclic P r:ℝ)-1024*10^9*(z:ℝ)|≤512*10^9:=by exact_mod_cast prox
 calc
  _ ≤ |(trueMass c r).re-(cyclic P r:ℝ)/(1024*10^12*10^9)|+ |(cyclic P r:ℝ)/(1024*10^12*10^9)-(z:ℝ)/10^12|:=abs_sub_le .. 
  _ < _:=by
   rw[show (cyclic P r:ℝ)/(1024*10^12*10^9)-(z:ℝ)/10^12=((cyclic P r:ℝ)-1024*10^9*(z:ℝ))/(1024*10^12*10^9) by ring,abs_div,abs_of_pos (by norm_num : (0:ℝ)<1024*10^12*10^9)]
   exact (add_lt_add_of_lt_of_le e (div_le_div_of_nonneg_right zz (by norm_num : (0:ℝ)≤1024*10^12*10^9))).trans (by norm_num)
#print axioms true_forcing_rounded
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
