import SphericalDesigns.WindMasks.Binding
import SphericalDesigns.WindCells.Derived
import SphericalDesigns.WindCells.Decode
namespace SphericalDesigns.Mask.Coefficients.Chart
open SphereCert.Support
set_option maxRecDepth 80000
set_option maxHeartbeats 900000
def s : ℤ := 2^64
def allowance : ℤ := 2^26
def field : Nat → ZWord
 | 0=>mone | 1=>mtwo | 2=>mbase | 3=>mone.tail | 4=>mtwo.tail | 5=>slope mone | _=>slope mtwo
def qword(a:ℤ)(g:Nat):ZWord:=fastShift (2^1700) a 100 (field g)
lemma budget (g:Nat)(hg:g<7): (116:ℤ)^(field g).length*size (field g)<2^1700:=by interval_cases g <;>decide +kernel
def normDen(g:Nat):ℤ:=den*100^((field g).length-1)
def checked(a:ℤ)(g:Nat)(bs:List ZBox):Bool:=
 let q:=qword a g
 decide (|a|+1≤116) && decide (model s (normDen g) 17 q=bs) && tailTest q 17 s (normDen g) allowance
theorem chart_sound{a:ℤ}{g:Nat}(bs:List ZBox)(g7:g<7)(ok:checked a g bs=true)
 {X:ZBox}{u:ℝ}(xu:X.Holds s u)(ub:|u|≤(129/100:ℝ)):
 (pad (hornerBox s X bs) allowance).Holds s (eval (((a:ℝ)+u)/100) (field g)/den):=by
 simp only[checked,Bool.and_eq_true,decide_eq_true_eq] at ok
 obtain ⟨⟨ha,hb⟩,ht⟩:=ok
 rw[←hb]
 have ns:0<(field g).length:=by interval_cases g <;>decide +kernel
 have dp:0<den:=by decide
 have np:0<normDen g:=by dsimp[normDen];positivity
 have dg:(100:ℤ)*normDen g=100^(field g).length*den:=by
  have le:(field g).length=(field g).length-1+1:=by omega
  dsimp[normDen];nth_rw 2 [le];rw[pow_succ];ac_rfl
 apply true_model (field g) (qword a g) a 100 (by decide) np (by decide) dp dg 17 _ ht xu ub
 intro u
 rw[show qword a g=(aff a 100 (field g)).2 from fastShift_eq _ (by decide) (by decide) ha (budget _ g7)]
 simpa only[aff_den,Int.cast_pow] using aff_value a 100 (field g) u (by decide)
#print axioms chart_sound
end SphericalDesigns.Mask.Coefficients.Chart
