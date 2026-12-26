import SphericalDesigns.PolarFFT954.Trace
import SphericalDesigns.PolarExactBlending
import SphericalDesigns.PolarManuscriptTail
import SphericalDesigns.PolarFFT954.PolarDFT
import SphericalDesigns.PolarEvalSample
import SphericalDesigns.Source954.Spectrum
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
open Real Complex Latitude.Kernel PolarSinc
noncomputable section
theorem f_cont(s:Bool):Continuous (f s):=(clipped_smooth (f:=tPair s) (fun _ a b=>
 real_pair_analytic s (by norm_num:950≤(954:ℝ)) alpha954params.2.1 alpha954params.2.2.1
 alpha954params.1.le alpha954params.2.2.2.1 a b)).continuous
lemma polar_decay(s:Bool)(k:ℤ)(kn:k≠0):‖Operator.coeff (f s) k‖≤polarCap/|(k:ℝ)|^12:=by
 have p:=genuine_symbol_decay s (by norm_num:950≤(954:ℝ)) alpha954params.2.1 alpha954params.2.2.1
     alpha954params.1.le alpha954params.2.2.2.1 alpha954params.2.2.2.2 (neg_ne_zero.mpr kn)
 simpa only[Operator.physCoeff,neg_neg,Int.cast_neg,abs_neg] using p
def polarCenter(s:Bool)(k:ℤ):ℂ:=64*Packed.approx (layers s 10) (Mass954.signedBin k).val
theorem true_polar_coefficients (s:Bool)(k:ℤ)(hr:|k|≤125):
 ‖Operator.physCoeff (f s) k-polarCenter s k‖<12/10^9:=by
 let j:=Mass954.signedBin k
 have gg(i:ℕ)(hi:i<1024):G s i=(1/64:ℂ)*Operator.blendF (f s) (centered i):=by
   unfold G f;rw[actual_blend s i hi]
 have calc0:=polar_DFT s j
 rw[eval_scale_sample (f s) (f_cont s) (G s) (1/64) gg] at calc0
 have modj:(1024:ℤ)∣k-(j.val:ℤ):=by dsimp[j,Mass954.signedBin];omega
 have ee:=Operator.sample_mod (f_cont s) (Operator.absolute (polar_decay s)) modj
 have ac:=Operator.single_alias (f_cont s) (polar_decay s) k hr
 rw[ee,norm_sub_rev] at ac
 have cc:=calc0
 let S:=Operator.sample (f s) (f_cont s) 1024 (j:ℤ)
 let Q:=Packed.approx (layers s 10) j.val
 have sc:‖S-64*Q‖=64*‖(1/64:ℂ)*S-Q‖:=by
   rw[show S-64*Q=(64:ℂ)*((1/64)*S-Q) by ring,norm_mul];norm_num
 have er:‖S-64*Q‖<64*(186/10^12):=sc.trans_lt (mul_lt_mul_of_pos_left cc (by norm_num))
 have ax:=dist_triangle (Operator.physCoeff (f s) k) S (64*Q)
 simp only[dist_eq_norm] at ax
 change ‖Operator.physCoeff (f s) k-64*Q‖<_
 apply ax.trans_lt
 calc
  _ < 2*polarCap/(11*898^11)+64*(186/10^12):=add_lt_add_of_le_of_lt ac er
  _ < _:=by norm_num[polarCap]
#print axioms true_polar_coefficients
end
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
