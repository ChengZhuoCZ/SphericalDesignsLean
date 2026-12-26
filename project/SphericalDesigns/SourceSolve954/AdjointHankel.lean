import SphericalDesigns.SourceSolve954.PolyFacts
import SphericalDesigns.SourceSolve954.Hankel
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open ExactWordConvolution Polynomial Finset
noncomputable section
set_option maxHeartbeats 1500000
set_option maxRecDepth 16384
structure AWitness where
 x:ℕ
 y:ℕ
 n:ℕ
 s:ℕ
deriving DecidableEq,Repr
def AWitness.input (a:AWitness)(c:Bool):ℕ:=if c then a.x else a.y
def AWitness.output (a:AWitness)(c:Bool):ℕ:=if c then a.n else a.s
def AWitness.w (a:AWitness)(j:ℕ):ℤ:=signed B104 (a.input (sel j)) (j%125)
def AWitness.kword(r c:Bool):ℕ:=if r=c then PolyData.K0 else if r then PolyData.K1 else PolyData.K2
theorem eval_kword(r c:Bool):(vec 125 (selK r c)).eval (B104:ℤ)=polyCode 125 (AWitness.kword r c):=by
 cases r <;>cases c <;>first|exact evK0|exact evK1|exact evK2|exact evBottom
/-- Transposing a Hankel kernel swaps channel labels, not the two time indices. -/
def adjProduct(a:AWitness)(c:Bool):Polynomial ℤ:=
 vec 125 (selK true c)*vec 125 (signed B104 a.x)+vec 125 (selK false c)*vec 125 (signed B104 a.y)
def AWitness.check(a:AWitness)(c:Bool):Prop:=
 a.x<B104^125 ∧ a.y<B104^125 ∧ a.output c<B104^250 ∧
 (∀j:Fin 125,|signed B104 a.x j|≤2^45 ∧ |signed B104 a.y j|≤2^45) ∧
 polyCode 125 (AWitness.kword true c)*polyCode 125 a.x+
 polyCode 125 (AWitness.kword false c)*polyCode 125 a.y=polyCode 250 (a.output c)
instance (a:AWitness)(c:Bool):Decidable (a.check c):=by unfold AWitness.check;infer_instance
theorem adjProduct_sound (a:AWitness)(c:Bool)(e:a.check c):
 adjProduct a c=vec 250 (signed B104 (a.output c)):=by
 rcases e with ⟨hx,hy,ho,hw,h⟩
 apply verifyPair (A:=2^50) (D:=2^45) (by decide) (by decide) (kb true c) (kb false c)
  (fun i hi=>(hw ⟨i,hi⟩).1) (fun i hi=>(hw ⟨i,hi⟩).2) (by norm_num) (by decide)
 rw[eval_kword,eval_kword,evalWord hx,evalWord hy,evalWord ho];exact h
theorem adj_half (c b:Bool)(a:AWitness){i:ℕ}(hi:i<125):
 (vec 125 (selK b c)*vec 125 (signed B104 (a.input b))).coeff (124-i)=
 ∑j∈range 125,HC b c j i*signed B104 (a.input b) j:=by
 rw[mul_comm,product_coeff];apply sum_congr rfl;intro j _
 unfold HC
 by_cases p:j+i+1≤125
 · rw[if_pos p,if_pos (show j≤124-i ∧ 124-i-j<125 by omega),show 124-i-j=125-(j+i+1) by omega,mul_comm];rfl
 · rw[if_neg p,if_neg (show ¬(j≤124-i ∧ 124-i-j<125) by omega),mul_zero,zero_mul]
theorem adj_split(i:ℕ)(a:AWitness):
 (∑j∈range 250,HC (sel j) (sel i) (j%125) (i%125)*a.w j)=
 (adjProduct a (sel i)).coeff (124-i%125):=by
 unfold adjProduct;rw[coeff_add]
 change _=(vec 125 (selK true _) * vec 125 (signed B104 (a.input true))).coeff _+
  (vec 125 (selK false _) * vec 125 (signed B104 (a.input false))).coeff _
 rw[adj_half _ _ _ (by omega),adj_half _ _ _ (by omega),show (250:ℕ)=125+125 by decide,sum_range_add]
 apply congrArg₂ (·+·)
 · apply sum_congr rfl;intro j hj;have h:=mem_range.mp hj
   simp[AWitness.w,sel,h,Nat.mod_eq_of_lt h]
 · apply sum_congr rfl;intro j hj;have h:=mem_range.mp hj
   have q:¬125+j<125:=by omega
   simp[AWitness.w,sel,h,q,Nat.add_mod,Nat.mod_eq_of_lt h]
theorem adjoint_action(i:I250)(a:AWitness)(e:a.check (sel i.val)):
 (∑j∈range 250,cellT j i.val*a.w j)=sc*a.w i.val-signed B104 (a.output (sel i.val)) (124-i.val%125):=by
 have hp:124-i.val%125<250:=by omega
 have eq: (adjProduct a (sel i.val)).coeff (124-i.val%125)=signed B104 (a.output (sel i.val)) (124-i.val%125):=by
  rw[adjProduct_sound _ _ e,coeff_vec,if_pos hp]
 rw[←eq,←adj_split]
 rw[show (∑j∈range 250,cellT j i.val*a.w j)=∑j∈range 250,
    (di j i.val*sc*a.w j-HC (sel j) (sel i.val) (j%125) (i.val%125)*a.w j) by
       apply sum_congr rfl;intro j _;unfold cellT HC sel;dsimp only;rw[sub_mul],sum_sub_distrib]
 congr 1;rw[sum_eq_single i.val]
 · simp[di]
 · intro j _ ne;simp[di,ne]
 · simp[i.isLt]
def under (a c:Bool)(k:ℤ):ℤ:=if -125≤k ∧ k<125 then center (k+125).toNat a c else 0
def adjSeed (c:Bool)(d:ℕ)(μ:ℤ)(i:ℕ):ℤ:=
 2^20*under c (sel i) ((d:ℤ)-(i%125:ℕ))-μ*under false (sel i) (-(i%125:ℕ))
def adjResidual (a:AWitness)(μ:ℤ)(c:Bool)(d i:ℕ):ℤ:=
 (sc*a.w i-signed B104 (a.output (sel i)) (124-i%125))*2^20-adjSeed c d μ i*10^12
def adjResidualSum(a:AWitness)(μ:ℤ)(c:Bool)(d:ℕ):ℕ:=((List.range 250).map fun j=>(adjResidual a μ c d j).natAbs).sum
theorem adj_residual_semantics (a:AWitness)(c:Bool)(d:ℕ)(μ:ℤ)(i:I250)(v:a.check (sel i.val)):
 adjResidual a μ c d i.val=
 (∑j∈range 250,cellT j i.val*a.w j)*2^20-adjSeed c d μ i.val*10^12:=by
 rw[adjoint_action _ _ v];rfl
#print axioms adjoint_action
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
