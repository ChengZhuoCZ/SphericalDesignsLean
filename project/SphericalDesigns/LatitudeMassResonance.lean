import SphericalDesigns.LatitudeMassRows
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
open Real Complex Finset MeasureTheory SphereCert.Support BoxFFT
noncomputable section
set_option maxHeartbeats 900000
set_option exponentiation.threshold 1024
lemma beta_at_zero(r:ℕ):Bjet r 0=I^r*(momentQ r:ℂ):=by
 have f(x:ℝ):bint r 0 x=I^r*((dens x*x^r:ℝ):ℂ):=by unfold bint P W;simp[mul_pow] <;>ring
 unfold Bjet;simp_rw[f];rw[intervalIntegral.integral_const_mul,intervalIntegral.integral_ofReal]
 change I^r*(mom r:ℂ)=_;rw[valueQ];push_cast;rfl
def iCycle(u:Box):ℕ→Box
 | 0 =>u
 | n+1 =>Numeric.rot (iCycle u n)
lemma cycle_ok{q:ℕ}{w:Box}{z:ℂ}(h:Holds q w z)(n:ℕ):
 Holds q (iCycle w n) (I^n*z):=by
 induction n with
 |zero=>simpa[iCycle] using h
 |succ n ih=>rw[pow_succ',mul_assoc];exact Numeric.hrot ih
def realBox(b:ZBox):Box:=⟨b,⟨0,0⟩⟩
lemma realBox_ok{q:ℕ}{b:ZBox}{s:ℝ}(h:b.Holds q s):Holds q (realBox b) (s:ℂ):=by exact ⟨h,by simp[realBox,ZBox.Holds]⟩
def resonB(j:ℕ):Box:=iCycle (realBox (ratCell Q300 (momentQ j/j.factorial))) j
def resonT(j:ℕ):Box:=iCycle (realBox (ratCell Q300 (1/(j+1).factorial))) j
lemma reson_beta(j:ℕ):Holds Q300 (resonB j) (betaSeries 0 j):=by
 have a:betaSeries 0 j=bn j 0:=by rw[bn,calc_jet];rfl
 rw[a,bn,beta_at_zero]
 convert cycle_ok (realBox_ok (ratCell_sound Q300 (momentQ j/j.factorial))) j using 1;push_cast;ring
lemma reson_interval(j:ℕ):Holds Q300 (resonT j) (intervalCoeff 0 j):=by
 rw[←normalized_interval,tjet_resonant]
 convert cycle_ok (realBox_ok (ratCell_sound Q300 (1/(j+1).factorial))) j using 1;push_cast;ring
def rz(j:ℕ):Box:=sumBox (fun p=>mulB Q300 (resonT p) (resonB (j-p))) (j+1)
lemma rz_sound(j:ℕ):Holds Q300 (rz j) (conv (intervalCoeff 0) (betaSeries 0) j):=by
 apply sumBox_ok;intro p;apply hmul (by decide:0<(Q300:ℤ)) (reson_interval _) (reson_beta _)
def resonant:Box:=sumBox (fun j=>Numeric.scale Q300 (divPos (SphereCert.Support.powB Q300 (intMulB piWide 2) j) ((j:ℤ)+1)) (rz j)) 64
theorem resonant_ok:Holds Q300 resonant (averaged 0 0):=by
 change Holds Q300 _ (∑j∈range 64, ((2*(π:ℂ))^j/((j:ℂ)+1))*conv (intervalCoeff (ν 0 0)) (betaSeries (ν 0 0)) j)
 simp only[ν,Int.cast_zero,mul_zero,sub_zero];apply sumBox_ok;intro j
 have hj:=SphereCert.Support.powB_sound (by decide:0<(Q300:ℤ)) (intMulB_sound 2 piWide_ok) j
 have hh:=divPos_sound (d:=(j:ℤ)+1) (by positivity) hj
 convert Numeric.hscale (by decide:0<Q300) hh (rz_sound j) using 1;push_cast;ring
#print axioms resonant_ok
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
