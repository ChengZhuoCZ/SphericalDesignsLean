import SphericalDesigns.Joint954.Symmetry
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Analysis.Complex.Basic
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Joint954
open Finset
noncomputable section
set_option maxHeartbeats 700000
/-- Shifting a 250 bin crop of the closed bank of 251 coefficients loses the
coefficient at one end and acquires the OTHER end.  No periodic folding or
empirical smallness is presumed. -/
theorem half_open (f:ℕ→ℂ):
 (∑i∈range 250,f i)-(∑i∈range 250,f (i+1))=f 0-f 250:=by
 have a:=sum_range_succ f 250
 have b:=sum_range_succ' f 250
 linear_combination b-a
def closedQ(c:Bool)(n:Fin 15)(i:ℕ):ℂ:=(cf c n.val i:ℂ)/10^12
lemma phase_sq(c:Bool)(n:ℕ):(phase c n)^2=1:=by
 unfold phase;rw[mul_pow,←pow_mul,Nat.mul_comm (n+1) 2,pow_mul]
 cases c <;> norm_num
lemma all_pairs{c:Bool}{n:Fin 15}(h:∀i:Fin 126,paired c n.val i.val)(i:Fin 251):
 cf c n.val (250-i.val)=phase c n.val*cf c n.val i.val:=by
 by_cases hi:i.val≤125
 · exact h ⟨i.val,by omega⟩
 · let j:Fin 126:=⟨250-i.val,by omega⟩
   have w:=h j;unfold paired at w
   rw[show 250-j.val=i.val by dsimp[j];omega] at w
   have s:=phase_sq c n.val
   change cf c n.val j.val=_
   rw[w,←mul_assoc,←sq,s,one_mul]
/-- Error on the reflected functional, after applying the exact odd/even
parity to the full bank. The two source entries need not agree. -/
theorem reflected_error {c:Bool}{n:Fin 15}(h:∀i:Fin 126,paired c n.val i.val)
 (v:ℕ→ℂ){B E:ℝ}(bd0:‖v 0‖≤B)(bd1:‖v 250‖≤B)
 (e0:‖closedQ c n 0‖≤E)(e1:‖closedQ c n 250‖≤E):
 ‖(∑i∈range 250,closedQ c n i*v i)-
    (phase c n.val:ℂ)*(∑i∈range 250,closedQ c n (249-i)*v (i+1))‖≤2*E*B:=by
 have p:∀i∈range 250,(phase c n.val:ℂ)*(closedQ c n (249-i)*v (i+1))=
    closedQ c n (i+1)*v (i+1):=by
  intro i hi
  have b:=mem_range.mp hi
  have q:=all_pairs h (⟨i+1,by omega⟩:Fin 251)
  change cf c n.val (250-(i+1))=_ at q
  rw[show 250-(i+1)=249-i by omega] at q
  have e:((phase c n.val:ℂ))^2=1:=by exact_mod_cast phase_sq c n.val
  simp only[closedQ,q,Int.cast_mul]
  linear_combination ((cf c n.val (i+1):ℂ)*v (i+1)/10^12)*e
 rw[mul_sum,sum_congr rfl p,half_open (fun i=>closedQ c n i*v i)]
 apply (norm_sub_le ..).trans
 rw[norm_mul,norm_mul]
 linarith only[mul_le_mul e0 bd0 (norm_nonneg _) ((norm_nonneg _).trans e0),
   mul_le_mul e1 bd1 (norm_nonneg _) ((norm_nonneg _).trans e1)]
#print axioms reflected_error
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.Joint954
