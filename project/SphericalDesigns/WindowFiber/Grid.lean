import SphericalDesigns.WindowFiber.Fibers
import SphericalDesigns.WindowFiber.GridClass
namespace SphericalDesigns.Wind
open Finset Complex ZMod SphericalDesigns.Construction
noncomputable section
set_option maxRecDepth 32768
set_option maxHeartbeats 1000000
def spectralWeight(t u:ℝ):ℝ:=u^2+t^2
def rowG{L:ℕ}(t:ℝ)(A:Frequencies L→ℂ)(k:Channel)(i:Frequencies L):ℂ:=(mult k (valK i) t:ℂ)*A i
def charSample{L M:ℕ}[NeZero M](t:ℝ)(A:Frequencies L→ℂ)(k:Channel)(j:ZMod M):ℂ:=
 ∑i,rowG t A k i*stdAddChar ((signedK i:ZMod M)*j)
lemma single_signed{u t:ℝ}(d:0<diagR |u| t):0<diagR u t:=by
 cases le_total 0 u with
 |inl h=>rwa[abs_of_nonneg h] at d
 |inr h=>rwa[abs_of_nonpos h,diag_reflect] at d
lemma class_estimate {L M:ℕ}[NeZero M](l:0<L)(lm:L<M)(al:1057/1000≤(M:ℝ)/L)(ah:(M:ℝ)/L≤1060/1000)
 (ds:∀(j:Fin 32),passDiag (diagBox j)=true)(pa:∀(i:Fin 2)(j:Fin 32),seedPair i j=true)
 (r:ZMod M)(R:Bool)(A:Frequencies L→ℂ):
 (21/10000+rem)*(∑i∈classOf L M r,spectralWeight (valRadius R) (valK i)*‖A i‖^2)≤
 ∑k:Channel,rate k*‖∑i∈classOf L M r,rowG (valRadius R) A k i‖^2:=by
 let B:=classOf L M r
 have c:=class_size lm r
 rcases Nat.lt_or_ge B.card 2 with p|p
 · by_cases nop:B.card=0
   · have e:B=∅:=card_eq_zero.mp nop
     change _*(∑i∈B,_)≤∑k:Channel,rate k*‖∑i∈B,_‖^2;simp[e]
   · obtain ⟨i,ei⟩:=card_eq_one.mp (show B.card=1 by omega)
     change _*(∑i∈B,_)≤∑k:Channel,rate k*‖∑i∈B,_‖^2;rw[ei];simp only[sum_singleton]
     have hi:=val_limits l i
     exact fiber_one (single_signed (all_diag_of ds (abs_nonneg (valK i)) (abs_le.mpr hi) R)) (A i)
 · have eq:B.card=2:=Nat.le_antisymm c p
   obtain ⟨i,j,diff,bb⟩:=card_eq_two.mp eq
   have bi:i∈B:=by simp[bb]
   have bj:j∈B:=by simp[bb]
   have g:=all_alias_pair pa al ah (val_limits l i).1 (val_limits l i).2 (val_limits l j).1 (val_limits l j).2 (real_gap l lm bi bj diff) R
   change _*(∑i∈B,_)≤∑k:Channel,rate k*‖∑i∈B,_‖^2
   rw[bb];simp only[sum_insert (show i∉({j}:Finset _) by simpa),sum_singleton]
   exact fiber_two 0 (A i) (A j) g
/-- Signed ideal-grid inequality on the complete periodic lattice.
No independence between two aliases is postulated. The sampling operator
acts on a single complex coefficient vector for both gradient directions. -/
theorem true_grid_of_certificate{L M:ℕ}[NeZero M](l:0<L)(lm:L<M)(al:1057/1000≤(M:ℝ)/L)(ah:(M:ℝ)/L≤1060/1000)
 (ds:∀(j:Fin 32),passDiag (diagBox j)=true)(pa:∀(i:Fin 2)(j:Fin 32),seedPair i j=true)(R:Bool)(A:Frequencies L→ℂ):
 (M:ℝ)*(21/10000+rem)*(∑i,spectralWeight (valRadius R) (valK i)*‖A i‖^2)≤
 ∑k:Channel,rate k*(∑j:ZMod M,‖charSample (valRadius R) A k j‖^2):=by
 have p:=sum_le_sum (s:=univ) (fun r _=>class_estimate l lm al ah ds pa r R A)
 rw[←mul_sum,sum_comm] at p
 have ee(f:Frequencies L→ℝ):(∑r:ZMod M,∑i∈classOf L M r,f i)=∑i,f i:=by
   simpa only[classOf] using (sum_fiberwise univ (fun i:Frequencies L=>(signedK i:ZMod M)) f)
 rw[ee] at p
 have eq(k:Channel):(∑j:ZMod M,‖charSample (valRadius R) A k j‖^2)=
   (M:ℝ)*∑r:ZMod M,‖∑i∈classOf L M r,rowG (valRadius R) A k i‖^2:=sampled_ring_energy signedK _
 simp_rw[eq]
 have z:=mul_le_mul_of_nonneg_left p (show 0≤(M:ℝ) by positivity)
 convert z using 1
 · ring
 · rw[mul_sum];apply sum_congr rfl;intro k _;rw[←mul_sum];ring
#print axioms true_grid_of_certificate
end
end SphericalDesigns.Wind
