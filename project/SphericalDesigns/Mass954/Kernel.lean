import SphericalDesigns.Source954.Spectrum
import SphericalDesigns.LatitudeResidueTail
namespace SphericalDesigns.Construction.BoxFFT.Mass954
open Real Complex Latitude.Kernel
noncomputable section
set_option maxHeartbeats 800000
/-- Physical Fourier representatives, both signs including the two distinct extreme labels ±504. -/
def rep (k:ℤ):ℤ:=(k+504)%1009-504
lemma rep_range(k:ℤ):|rep k|≤504:=by unfold rep;rw[abs_le];constructor <;>omega
lemma rep_period(k:ℤ):1009 ∣ k-rep k:=by unfold rep;omega
def actualKernel(c:Bool)(r:ℤ):ℂ:=Operator.sourcePeriod (Operator.physCoeff (massActual c 4)) 1009 r
def fftKernel(c:Bool)(r:ℤ):ℂ:=Packed.approx (layers c 10) (signedBin (rep r)).val
theorem period_eq(c:Bool)(k:ℤ): actualKernel c k=actualKernel c (rep k):=by
 unfold actualKernel Operator.sourcePeriod
 apply tsum_congr;intro p
 have e:=rep_period k
 have d:1009 ∣ p-k ↔ 1009 ∣ p-rep k:=by
  constructor
  · intro h;convert dvd_add h e using 1 <;>ring
  · intro h;convert dvd_sub h e using 1 <;>ring
 simp only[d]
/-- At all 1009 physical shifts incl ±504: exact 1009-alias sum vs
the integer 1024-FFT. The two alias tails are separate, not treated as the same period. -/
theorem actual_mass_circle(c:Bool)(r:ℤ) : ‖actualKernel c r-fftKernel c r‖<190/10^12:=by
 let k:=rep r
 let j:=signedBin k
 have hh:=rep_range r
 have dec (n:ℤ)(hn:n≠0) : ‖Operator.physCoeff (massActual c 4) n‖≤Operator.tailM 24 (15/2)/|(n:ℝ)|^12 :=by
  simpa only[Operator.physCoeff,Int.cast_neg,abs_neg] using Operator.actual_mass_decay c 4 (neg_ne_zero.mpr hn)
 have t:=Operator.source_alias_bound dec 1024 k (by decide) 519 (by decide) (by dsimp[k];omega)
 have b:=Operator.source_alias_bound dec 1009 k (by decide) 504 (by decide) (by dsimp[k];omega)
 have z:Operator.sourcePeriod (Operator.physCoeff (massActual c 4)) 1024 k =
   Operator.sample (massActual c 4) (massCont c 4) 1024 k :=
  (Operator.exact_alias (massCont c 4) (Operator.absolute (fun l hl=>Operator.actual_mass_decay c 4 hl)) 1024 (by decide) k).tsum_eq
 have modj:(1024:ℤ)∣k-(j.val:ℤ):=by dsimp[j,signedBin];omega
 have sm:=Operator.sample_mod (massCont c 4) (Operator.absolute (fun l hl=>Operator.actual_mass_decay c 4 hl)) modj
 rw[z,sm,norm_sub_rev] at t
 have q:=Packed.normalized_error (layers c 10) j.val _ (full_mass_dft c j)
 have bound (i:ℕ)(hi : 0 < i): 2*Operator.tailM 24 (15/2)/(11*(i:ℝ)^11)≤2*400000000000000000/(11*(i:ℝ)^11):=by
   gcongr;exact Operator.massTailM
 rw[period_eq]
 change ‖actualKernel c k-Packed.approx (layers c 10) j.val‖<_
 let p:=Operator.physCoeff (massActual c 4) k
 let s:=Operator.sample (massActual c 4) (massCont c 4) 1024 (j.val:ℤ)
 have e:=dist_triangle (actualKernel c k) p (Packed.approx (layers c 10) j.val)
 have f:=dist_triangle p s (Packed.approx (layers c 10) j.val)
 simp only[dist_eq_norm] at e f
 apply lt_of_le_of_lt (e.trans (add_le_add_left f _))
 calc
  _ ≤ 2*400000000000000000/(11*504^11) + (2*400000000000000000/(11*519^11)+ 186/10^12):=
    add_le_add (b.trans (bound _ (by decide))) (add_le_add (t.trans (bound _ (by decide))) q.le)
  _ < _:=by norm_num
#print axioms actual_mass_circle
end
end SphericalDesigns.Construction.BoxFFT.Mass954
