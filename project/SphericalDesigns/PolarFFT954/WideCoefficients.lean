import SphericalDesigns.PolarFFT954.Coefficients
import SphericalDesigns.LatitudeResidueTail
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
open Real Complex Latitude.Kernel PolarSinc
noncomputable section
set_option maxHeartbeats 1000000
theorem whole_sample (s:Bool)(k:ℤ)(hr:|k|≤504):‖Operator.physCoeff (f s) k-polarCenter s k‖<12/10^9:=by
 let j:=Mass954.signedBin k
 have gg(i:ℕ)(hi:i<1024):G s i=(1/64:ℂ)*Operator.blendF (f s) (centered i):=by
   unfold G f;rw[actual_blend s i hi]
 have calc0:=polar_DFT s j
 rw[eval_scale_sample (f s) (f_cont s) (G s) (1/64) gg] at calc0
 have modj:(1024:ℤ)∣k-(j.val:ℤ):=by dsimp[j,Mass954.signedBin];omega
 have ee:=Operator.sample_mod (f_cont s) (Operator.absolute (polar_decay s)) modj
 have hc(n:ℤ)(ne:n≠0):‖Operator.physCoeff (f s) n‖≤polarCap/|(n:ℝ)|^12:=by
  simpa only[Operator.physCoeff,Int.cast_neg,abs_neg] using polar_decay s (-n) (neg_ne_zero.mpr ne)
 have ac:=Operator.source_alias_bound hc 1024 k (by decide) 519 (by decide) (by omega)
 have sx:Operator.sourcePeriod (Operator.physCoeff (f s)) 1024 k=Operator.sample (f s) (f_cont s) 1024 k:=
   (Operator.exact_alias (f_cont s) (Operator.absolute (polar_decay s)) 1024 (by decide) k).tsum_eq
 rw[sx,ee,norm_sub_rev] at ac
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
  _ < 2*polarCap/(11*519^11)+64*(186/10^12):=add_lt_add_of_le_of_lt ac er
  _ < _:=by norm_num[polarCap]
#print axioms whole_sample
end
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
