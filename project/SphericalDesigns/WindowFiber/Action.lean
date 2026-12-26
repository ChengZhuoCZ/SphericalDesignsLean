import SphericalDesigns.WindowFiber.Physical
import SphericalDesigns.WindowFiber.SignedChange
namespace SphericalDesigns.Wind
open Finset Complex ZMod
noncomputable section
set_option maxHeartbeats 1500000
def ideal {L M:ℕ}[NeZero M](A:Frequencies L→ℂ)(r:ℝ)(i b d:Bool)(j:ZMod M):ℂ:=
 mix b (wing A i d false r j) (wing A i d true r j)
lemma zero_wing {L M:ℕ}[NeZero M](A:Frequencies L→ℂ)(r:ℝ)(i b:Bool)(z:Shift M)(j:ZMod M):
 jetTerm (Bcoef A r i b) z 0 j=wing A i false b r j:=by
 change (z j:ℂ)^0/(Nat.factorial 0:ℂ)*gridValue _ j=_
 simp only[pow_zero,Nat.factorial_zero,Nat.cast_one,div_one,one_mul]
 apply sum_congr rfl;intro k _;simp only[jetCoeff,pow_zero,one_mul,Bcoef];ring
lemma one_wing {L M:ℕ}[NeZero M](A:Frequencies L→ℂ)(r:ℝ)(i b:Bool)(z:Shift M)(j:ZMod M):
 jetTerm (Bcoef A r i b) z 1 j=(z j) • wing A i true b r j:=by
 change (z j:ℂ)^1/(Nat.factorial 1:ℂ)*gridValue _ j=_
 rw[Complex.real_smul];simp only[Nat.factorial_one,Nat.cast_one,pow_one,div_one]
 apply congrArg (fun x:ℂ=>(z j:ℂ)*x)
 apply sum_congr rfl;intro k _;unfold jetCoeff Bcoef how;simp only[pow_one,Bool.false_eq_true,if_false,ite_true];ring
lemma value_zero{L M:ℕ}[NeZero M](A:Frequencies L→ℂ)(r:ℝ)(z s:Shift M)(i b:Bool)(j:ZMod M):
 JX A r z s 0 (i,b,j)=ideal A r i b false j:=by
 change mix b (_ :ℂ) (_:ℂ)=_;dsimp only;rw[zero_wing,zero_wing];rfl
lemma value_one{L M:ℕ}[NeZero M](A:Frequencies L→ℂ)(r:ℝ)(z s:Shift M)(i b:Bool)(j:ZMod M):
 JX A r z s 1 (i,b,j)=z j • ideal A r i b true j+s j • ideal A r i (!b) true j:=by
 change mix b (_ :ℂ) (_:ℂ)=_;dsimp only;rw[one_wing,one_wing];apply mix_linear
def wSigned(i b:Bool):ℝ:=if b then -η i else γ i
lemma wSigned_cap(i b:Bool):|wSigned i b|≤201/1000:=by cases i <;>cases b <;>norm_num[wSigned,γ,η]
lemma ideal_norm {L M:ℕ}[NeZero M](A:Frequencies L→ℂ)(r:ℝ)(i b d:Bool)(j:ZMod M):
 ‖ideal A r i b d j‖=‖charSample r A (i,b,d) j‖:=by
 rw[ideal,real_mixed ⟨i,b,d⟩,norm_mul,unit_phase,one_mul]
lemma discount_point {L M:ℕ}[NeZero M](A:Frequencies L→ℂ)(r:ℝ)(z s:Shift M)(hz:∀j,|z j|≤Z)(hs:∀j,|s j|≤S)(i:Bool)(j:ZMod M):
 (∑b:Bool,∑d:Bool, realCoeff i b d*‖ideal A r i b d j‖^2)≤
 ∑b:Bool,wSigned i b*(‖JX A r z s 0 (i,b,j)‖^2+
  2*inner ℝ (JX A r z s 0 (i,b,j)) (JX A r z s 1 (i,b,j))):=by
 simp only[Fintype.sum_bool,wSigned,Bool.false_eq_true,if_false,if_true,value_zero,value_one,Bool.not_true,Bool.not_false]
 linarith only[linear_discount i (ideal A r i false false j) (ideal A r i true false j)
  (ideal A r i false true j) (ideal A r i true true j) (z j) (s j) (hz j) (hs j)]
#print axioms discount_point
end
end SphericalDesigns.Wind
