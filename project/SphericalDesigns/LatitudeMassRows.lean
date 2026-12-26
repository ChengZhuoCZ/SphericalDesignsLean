import SphericalDesigns.LatitudeMassConjugate
import SphericalDesigns.LatitudeScalarReality
import SphericalDesigns.LatitudeSeed300
import SphericalDesigns.LatitudeSine300
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
open Real Complex Finset SphereCert.Support BoxFFT
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 920000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1024
def strict(z:ZBox):Bool:=decide (0<z.lo ∨ z.hi<0)
lemma nz_of_box{q:ℕ}{z:ZBox}{v:ℝ}(hp:0<q)(h:z.Holds q v)(hs:strict z):v≠0:=by
 intro hz;subst v;have w:=of_decide_eq_true hs
 rcases w with a|a
 · have b:(0:ℝ)<z.lo:=by exact_mod_cast a
   simpa only[mul_zero] using (not_lt_of_ge h.1 (by simpa only[mul_zero] using b))
 · have b:(z.hi:ℝ)<0:=by exact_mod_cast a
   exact not_lt_of_ge (by simpa only[mul_zero] using h.2) b
def seedB (k:ℤ)(u:ℚ)(j:ℕ):ZBox:=
 let b:=seed300 k u
 (run Q300 (reciprocal Q300 (argBox k u)) b.1 b.2 j).1
def seedT(k:ℤ)(u:ℚ)(j:ℕ):Box:=
 (Numeric.run Q300 (reciprocal Q300 (argBox k u)) (phase300 u) j).2
theorem beta_slot(k:ℤ)(u:ℚ)(j:ℕ)(hk:|k|≤125)(hu:|u|≤2)(sep:strict (argBox k u)):
 (seedB k u j).Holds Q300 (br j (ν k u)):=by
 have qp:0<Q300:=by decide
 have a:=arg_ok k u;have z:=two_seeds k u hk hu
 exact (rows_hold qp (nz_of_box qp a sep) (reciprocal_ok qp (of_decide_eq_true sep) a) z.1 z.2 j).1
theorem interval_slot(k:ℤ)(u:ℚ)(j:ℕ)(hu:|u|≤2)(sep:strict (argBox k u)):
 Holds Q300 (seedT k u j) (intervalCoeff (ν k u) j):=by
 have qp:0<Q300:=by decide
 have a:=arg_ok k u
 exact (Numeric.trow qp (nz_of_box qp a sep) (reciprocal_ok qp (of_decide_eq_true sep) a) (phase_shift k u hu) j).2
def zeroBox:Box:=⟨⟨0,0⟩,⟨0,0⟩⟩
lemma zeroBox_ok(q:ℕ):Holds q zeroBox 0:=by simp[zeroBox,Holds,ZBox.Holds]
def sumBox(f:ℕ→Box):ℕ→Box
 | 0 =>zeroBox
 | n+1 =>addB (sumBox f n) (f n)
lemma sumBox_ok{q:ℕ}{f:ℕ→Box}{z:ℕ→ℂ}(hf:∀j,Holds q (f j) (z j))(n:ℕ):
 Holds q (sumBox f n) (∑j∈range n,z j):=by
 induction n with
 |zero=>simpa[sumBox] using zeroBox_ok q
 |succ n ih=>rw[sumBox,sum_range_succ];exact hadd ih (hf _)
def piWide:ZBox:=widenBy Q300 (ratCell Q300 center) (1/2^396)
lemma piWide_ok:piWide.Holds Q300 π:=by apply widenBy_sound (ratCell_sound ..);simpa only[Rat.cast_div,Rat.cast_one,Rat.cast_pow,Rat.cast_ofNat] using pi_close
def cauchy(k:ℤ)(u:ℚ)(j:ℕ):Box:=sumBox (fun p=>Numeric.scale Q300 (seedB k u (j-p)) (seedT k u p)) (j+1)
lemma cauchy_ok(k:ℤ)(u:ℚ)(j:ℕ)(hk:|k|≤125)(hu:|u|≤2)(sep:strict (argBox k u)):
 Holds Q300 (cauchy k u j) (conv (intervalCoeff (ν k u)) (betaSeries (ν k u)) j):=by
 apply sumBox_ok;intro p;rw[breal,mul_comm];apply Numeric.hscale (by decide:0<Q300) (beta_slot k u _ hk hu sep) (interval_slot k u p hu sep)
def averageBox(k:ℤ)(u:ℚ):Box:=sumBox (fun j=>Numeric.scale Q300
 (divPos (SphereCert.Support.powB Q300 (intMulB piWide 2) j) ((j:ℤ)+1)) (cauchy k u j)) 64
theorem averageBox_ok(k:ℤ)(u:ℚ)(hk:|k|≤125)(hu:|u|≤2)(sep:strict (argBox k u)):
 Holds Q300 (averageBox k u) (averaged k u):=by
 apply sumBox_ok;intro j
 have hj:=SphereCert.Support.powB_sound (by decide:0<(Q300:ℤ)) (intMulB_sound 2 piWide_ok) j
 have hh:=divPos_sound (d:=(j:ℤ)+1) (by positivity) hj
 convert Numeric.hscale (by decide:0<Q300) hh (cauchy_ok k u _ hk hu sep) using 1
 push_cast;ring
#print axioms averageBox_ok
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
