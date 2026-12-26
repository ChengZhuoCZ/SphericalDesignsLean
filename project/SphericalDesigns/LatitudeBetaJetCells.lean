import SphericalDesigns.LatitudeJetConvolution
import SphericalDesigns.LatitudeWidePi
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Finset SphereCert.Support
noncomputable section
set_option maxHeartbeats 900000
def csg(s:Bool)(n:ℕ):ℤ:=if s then (trigSigns n).1 else (trigSigns n).2
lemma csg_value(s:Bool)(n:ℕ):(csg s n:ℝ)=signRot s n:=by
 cases s <;> simp only[csg,signRot,Bool.false_eq_true,ite_false,ite_true,BoxFFT.Param.realTerms]
 · exact (trigSigns_correct n).2.symm
 · exact (trigSigns_correct n).1.symm
def uM(k:ℕ):ℚ:=20^k*momentQ k
def uterm(s:Bool)(r j:ℕ)(v:ℝ):ℝ:=
 (((v/20)^j/(j.factorial:ℝ))*(csg s j:ℝ))*(uM (r+j):ℝ)
lemma term_scaled(s:Bool)(r j:ℕ)(v:ℝ):
 ((1/20:ℝ)^r)*uterm s r j v=(v^j/(j.factorial:ℝ)*signRot s j)*(momentQ (r+j):ℝ):=by
 unfold uterm uM;push_cast;rw[csg_value,pow_add,div_pow,div_pow]
 have r0:(20:ℝ)^r≠0:=by positivity
 have j0:(20:ℝ)^j≠0:=by positivity
 have f0:(j.factorial:ℝ)≠0:=by exact_mod_cast Nat.factorial_ne_zero j
 field_simp;ring
def termBox(q r j:ℕ)(s:Bool)(v:ZBox):ZBox:=mulOut q
 (intMulB (monoBox q (divPos v 20) j) (csg s j)) (ratCell q (uM (r+j)))
lemma term_ok{q:ℕ}(hq:0<q){v:ℝ}{b:ZBox}(hb:b.Holds q v)(s:Bool)(r j:ℕ):
 (termBox q r j s b).Holds q (uterm s r j v):=by
 have hq':0<(q:ℤ):=by exact_mod_cast hq
 exact mulOut_sound hq' (intMulB_sound _ (monoBox_sound hq' (divPos_sound (by decide:0<(20:ℤ)) hb) j)) (ratCell_sound ..)
def sumCells(q r:ℕ)(s:Bool)(v:ZBox):ℕ→ZBox
 | 0=>termBox q r 0 s v
 | n+1=>plusB (sumCells q r s v n) (termBox q r (n+1) s v)
lemma parts_ok{q:ℕ}(hq:0<q){v:ℝ}{b:ZBox}(hb:b.Holds q v)(s:Bool)(r n:ℕ):
 (sumCells q r s b n).Holds q (∑j∈range (n+1),uterm s r j v):=by
 induction n with
 | zero=>simpa[sumCells] using term_ok hq hb s r 0
 | succ n ih=>rw[sum_range_succ];exact plusB_sound ih (term_ok hq hb s r _)
def evalMoment(q r n:ℕ)(s:Bool)(v:ZBox):ZBox:=
 padOne (divPos (sumCells q r s v n) (20^r))
theorem evalMoment_sound{q n:ℕ}(hq:0<q)(cut:40^(n+1)*q≤(n+1).factorial)
 {v:ℝ}{b:ZBox}(hb:b.Holds q v)(vmax:|v|≤800)(s:Bool)(r:ℕ):
 (evalMoment q r n s b).Holds q (jetMoment s r v):=by
 have dp:0<(20:ℤ)^r:=by positivity
 have h:=divPos_sound dp (parts_ok hq hb s r n)
 have eq:(∑j∈range (n+1),uterm s r j v)/((20:ℤ)^r:ℤ)=jetApprox s r n v:=by
  unfold jetApprox
  push_cast
  calc
   _ = (1/20:ℝ)^r*(∑j∈range (n+1),uterm s r j v):=by rw[div_pow,one_pow];ring
   _ = _:=by rw[mul_sum];exact sum_congr rfl fun j _=>term_scaled s r j v
 rw[eq] at h
 apply padOne_sound hq h
 have e:=jetMoment_error s r n v
 have b0:0≤|v| * D:=mul_nonneg (abs_nonneg _) dpos.le
 have b1:|v| * D≤40:=by unfold D;linarith
 have aux:(D^r)≤1:=pow_le_one₀ dpos.le (by norm_num[D])
 have fp:0<((n+1).factorial:ℝ):=by exact_mod_cast Nat.factorial_pos _
 have q0:0<(q:ℝ):=by exact_mod_cast hq
 apply e.trans
 calc
  _ ≤ 1*(40^(n+1)/((n+1).factorial:ℝ)):=mul_le_mul aux (div_le_div_of_nonneg_right (pow_le_pow_left₀ b0 b1 _) fp.le) (by positivity) (by norm_num)
  _ ≤ _:=by rw[one_mul,div_le_div_iff₀ fp q0,one_mul];exact_mod_cast cut
#print axioms evalMoment_sound
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
