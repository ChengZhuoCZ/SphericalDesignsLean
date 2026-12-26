import SphericalDesigns.WindowFiber.Joint
namespace SphericalDesigns.Wind
open Real Finset Complex ZMod
noncomputable section
set_option maxHeartbeats 1000000
abbrev Shift(M:ℕ):=ZMod M→ℝ
def displ {M:ℕ}(z s:Shift M)(b:Bool)(j:ZMod M):ℝ:=if b then z j-s j else z j+s j
def Bcoef {L:ℕ}(A:Frequencies L→ℂ)(r:ℝ)(i b:Bool)(v:Frequencies L):ℂ:=phaseHalf b (valK v)*(how i false (valK v) r*A v)
def ampG {L:ℕ}(A:Frequencies L→ℂ)(r:ℝ)(M:ℕ)(i:Bool):ℝ:=energy M (Bcoef A r i false)
lemma half_norm(b:Bool)(x:ℝ):‖phaseHalf b x‖=1:=Complex.norm_exp_ofReal_mul_I _
lemma fullEnergy {L:ℕ}(M:ℕ)(r:ℝ)(A:Frequencies L→ℂ):
 ∑i:Bool,ampG A r M i^2=2*(M:ℝ)*∑v,spectralWeight r (valK v)*‖A v‖^2:=by
 simp only[Fintype.sum_bool,ampG,energy_sq,←mul_add,←sum_add_distrib]
 congr 1
 apply sum_congr rfl;intro v _
 simp only[Bcoef,how,norm_mul,half_norm,one_mul,Bool.false_eq_true,if_false,if_true,Complex.norm_I,Complex.norm_real,Real.norm_eq_abs,norm_one,mul_one,mul_pow,sq_abs,spectralWeight]
 ring
lemma same_amp {L:ℕ}(M:ℕ)(r:ℝ)(A:Frequencies L→ℂ)(i b:Bool):energy M (Bcoef A r i b)=ampG A r M i:=by
 unfold ampG energy
 simp only[Bcoef,phaseHalf,norm_mul,Complex.norm_exp_ofReal_mul_I,one_mul]
def JX {L M:ℕ}[NeZero M](A:Frequencies L→ℂ)(r:ℝ)(z s:Shift M)(n:ℕ):JointVec M:=
 mixer (fun i b=>jetTerm (Bcoef A r i b) (displ z s b) n)
def JY {L M:ℕ}[NeZero M](A:Frequencies L→ℂ)(r:ℝ)(z s:Shift M):JointVec M:=
 mixer (fun i b=>moved (Bcoef A r i b) (displ z s b))
lemma shift_bound {M:ℕ}(z s:Shift M)(hz:∀j,|z j|≤Z)(hs:∀j,|s j|≤S)(b:Bool)(j:ZMod M):
 |displ z s b j|≤δ:=by
 have z1:=abs_le.mp (hz j);have s1:=abs_le.mp (hs j)
 cases b <;>simp only[displ,Bool.false_eq_true,if_false,if_true,δ] <;>apply abs_le.mpr <;>constructor <;>linarith
def size {L:ℕ}(M:ℕ)(r:ℝ)(A:Frequencies L→ℂ):ℝ:=Real.sqrt (∑i:Bool,ampG A r M i^2)
lemma size_sq {L:ℕ}(M:ℕ)(r:ℝ)(A:Frequencies L→ℂ):(size M r A)^2=2*(M:ℝ)*∑v,spectralWeight r (valK v)*‖A v‖^2:=by
 rw[size,Real.sq_sqrt (Finset.sum_nonneg (by intros;positivity)),fullEnergy]
theorem physical_bounds{L M:ℕ}[NeZero M](l:0<L)(lm:L<M)(A:Frequencies L→ℂ)(r:ℝ)(z s:Shift M)(hz:∀j,|z j|≤Z)(hs:∀j,|s j|≤S):
 ‖JX A r z s 0‖≤size M r A ∧
 ‖JY A r z s-JX A r z s 0‖≤(Real.exp δ-1)*size M r A ∧
 ‖(JY A r z s-JX A r z s 0)-JX A r z s 1‖≤(Real.exp δ-1-δ)*size M r A:=by
 have pd:0≤δ:=by norm_num[δ,Z,S]
 have q1:0≤Real.exp δ-1:=by linarith only[Real.add_one_le_exp δ,pd]
 have q2:0≤Real.exp δ-1-δ:=by linarith only[Real.add_one_le_exp δ]
 have pg(i:Bool):0≤ampG A r M i:=Real.sqrt_nonneg _
 have cap:=shift_bound z s hz hs
 constructor
 · have k:=mixer_cap (fun i b=>jetTerm (Bcoef A r i b) (displ z s b) 0) _ zero_le_one pg
   apply (one_mul (size M r A)) ▸ k
   intro i b;simpa [same_amp] using jet_norm l lm (Bcoef A r i b) (displ z s b) pd (cap b) 0
 constructor
 · unfold JY JX;rw[←mixer_sub]
   apply mixer_cap _ _ q1 pg;intro i b
   simpa only[same_amp] using first_remainder l lm (Bcoef A r i b) (displ z s b) pd (cap b)
 · rw[show JY A r z s-JX A r z s 0-JX A r z s 1=JY A r z s-(JX A r z s 0+JX A r z s 1) by abel]
   unfold JY JX;rw[←mixer_add,←mixer_sub]
   apply mixer_cap _ _ q2 pg;intro i b
   simpa only[same_amp] using second_remainder l lm (Bcoef A r i b) (displ z s b) pd (cap b)
#print axioms physical_bounds
end
end SphericalDesigns.Wind
