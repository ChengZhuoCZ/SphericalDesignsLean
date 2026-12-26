import SphericalDesigns.WindowFiber.Grid
namespace SphericalDesigns.Wind
open Finset Complex ZMod
noncomputable section
set_option maxHeartbeats 1000000
def mix(b:Bool)(x y:ℂ):ℂ:=if b then (x-y)/2 else (x+y)/2
lemma mix_sq(x y:ℂ):‖mix false x y‖^2+‖mix true x y‖^2=(‖x‖^2+‖y‖^2)/2:=by
 have h:=parallelogram_law_with_norm ℂ x y
 simp only[mix,if_true,Bool.false_eq_true,if_false,norm_div,Complex.norm_ofNat,div_pow]
 nlinarith only[h]
lemma mix_sum {α:Type*}[Fintype α](b:Bool)(x y:α→ℂ):
 mix b (∑i,x i) (∑i,y i)=∑i,mix b (x i) (y i):=by
 cases b <;>simp only[mix,Bool.false_eq_true,if_false,if_true,←sum_div,sum_sub_distrib,sum_add_distrib]
def phaseHalf(b:Bool)(u:ℝ):ℂ:=Complex.exp (((if b then -u/2 else u/2:ℝ):ℂ)*I)
def how(i d:Bool)(u r:ℝ):ℂ:=(if i then (r:ℂ) else I*(u:ℂ))*(if d then I*(u:ℂ) else 1)
def phaseLane(k:Channel):ℂ:=(if k.1 then 1 else I)*(if k.2.1 then I else 1)*(if k.2.2 then I else 1)
lemma unit_phase(k:Channel):‖phaseLane k‖=1:=by
 rcases k with ⟨i,b,d⟩;cases i <;>cases b <;>cases d <;>simp[phaseLane,norm_mul]
lemma half_mixed(b:Bool)(u:ℝ)(a:ℂ):mix b (phaseHalf false u*a) (phaseHalf true u*a)=
   (if b then I else 1)*(if b then (Real.sin (u/2):ℂ) else (Real.cos (u/2):ℂ))*a:=by
 cases b <;>simp only[mix,phaseHalf,Bool.false_eq_true,if_false,if_true,neg_div,Complex.exp_mul_I,←Complex.ofReal_cos,←Complex.ofReal_sin,Complex.cos_neg,Complex.sin_neg,Real.cos_neg,Real.sin_neg,Complex.ofReal_neg] <;>ring
def wing {L M:ℕ}[NeZero M](A:Frequencies L→ℂ)(i d b:Bool)(r:ℝ)(j:ZMod M):ℂ:=
 ∑v,phaseHalf b (valK v)*(how i d (valK v) r*A v*stdAddChar ((signedK v:ZMod M)*j))
theorem real_mixed(k:Channel){L M:ℕ}[NeZero M](r:ℝ)(A:Frequencies L→ℂ)(j:ZMod M):
 mix k.2.1 (wing A k.1 k.2.2 false r j) (wing A k.1 k.2.2 true r j)=
 phaseLane k*charSample r A k j:=by
 rcases k with ⟨i,b,d⟩
 unfold wing charSample
 rw[mix_sum,mul_sum]
 apply sum_congr rfl;intro v _
 rw[half_mixed]
 cases i <;>cases b <;>cases d <;>simp only[phaseLane,how,rowG,mult,lane,Bool.false_eq_true,if_false,if_true] <;>push_cast <;>ring
lemma mix_linear(b:Bool)(z s:ℝ)(x y:ℂ):
 mix b ((z+s) • x) ((z-s) • y) = z • mix b x y + s • mix (!b) x y:=by
 cases b <;>simp [mix,Complex.real_smul] <;>push_cast <;>ring
lemma mix_sub(b:Bool)(a b' c d:ℂ):mix b (a-c) (b'-d)=mix b a b'-mix b c d:=by cases b <;>simp[mix] <;>ring
lemma mix_add(b:Bool)(a b' c d:ℂ):mix b (a+c) (b'+d)=mix b a b'+mix b c d:=by cases b <;>simp[mix] <;>ring
#print axioms real_mixed
end
end SphericalDesigns.Wind
