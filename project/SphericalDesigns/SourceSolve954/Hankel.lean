import SphericalDesigns.SourceSolve954.PackedPoly
import SphericalDesigns.SourceSolve954.SourceData
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open ExactWordConvolution Polynomial Finset
noncomputable section
set_option maxHeartbeats 1200000
set_option maxRecDepth 10000
def HC (r c:Bool)(i j:ℕ):ℤ:=if i+j+1≤125 then center (125-(i+j+1)) r c else 0
def HV (v:Array ℤ)(c:Bool)(j:ℕ):ℤ:=v[j+(if c then 0 else 125)]!
def HS (r c:Bool)(v:Array ℤ):Polynomial ℤ:=(vec 125 (fun j=>center j r c))*(vec 125 (HV v c))
lemma hsum(r c:Bool)(v:Array ℤ){i:ℕ}(hi:i<125):
 (HS r c v).coeff (124-i)=∑j∈range 125,HC r c i j * HV v c j:=by
 unfold HS;rw[mul_comm,product_coeff]
 apply sum_congr rfl;intro j hj
 unfold HC;by_cases h:i+j+1≤125
 · rw[if_pos h,if_pos (show j≤124-i ∧ (124-i)-j<125 by omega)]
   rw[show 124-i-j=125-(i+j+1) by omega,mul_comm]
 · rw[if_neg h,if_neg (show ¬(j≤124-i ∧ 124-i-j<125) by omega),mul_zero,zero_mul]
lemma range_sum {A:Type*}[AddCommMonoid A](n:ℕ)(f:ℕ→A):((List.range n).map f).sum=∑i∈range n,f i:=by
 rw[finite_sum,Fin.sum_univ_eq_sum_range]
def sel (i:ℕ):Bool:=decide (i<125)
lemma split250 (i:ℕ)(v:Array ℤ):
 (∑j∈range 250, HC (sel i) (sel j) (i%125) (j%125)*v[j]!) =
 (HS (sel i) true v+HS (sel i) false v).coeff (124-i%125):=by
 rw[coeff_add,hsum _ _ _ (by omega),hsum _ _ _ (by omega)]
 rw[show (250:ℕ)=125+125 by decide,sum_range_add]
 congr 1
theorem action_hankel (i:Fin 250)(v:Array ℤ):
 ((List.range 250).map (fun j=>cellT i.val j*v[j]!)).sum=
  sc*v[i.val]!-(HS (sel i.val) true v+HS (sel i.val) false v).coeff (124-i.val%125):=by
 rw[range_sum,←split250]
 rw[show (∑j∈range 250,cellT i.val j*v[j]!)=
    ∑j∈range 250,(di i.val j*sc*v[j]!-HC (sel i.val) (sel j) (i.val%125) (j%125)*v[j]!) by
   apply sum_congr rfl;intro j _;unfold cellT HC sel;dsimp only;rw[sub_mul],sum_sub_distrib]
 congr 1
 rw[sum_eq_single i.val]
 · simp[di]
 · intro j _ ne;simp[di,Ne.symm ne]
 · simp[i.isLt]
#print axioms action_hankel
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
