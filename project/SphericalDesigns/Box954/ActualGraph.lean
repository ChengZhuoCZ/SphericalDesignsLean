import SphericalDesigns.Box954.NonlinearCosineAction
import SphericalDesigns.Box954.MotionAction
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
open Complex Real Finset Kernel Kernel.Characteristic.Direct954.SourceSolve
noncomputable section
set_option maxHeartbeats 900000
variable (P:(j:Fin 504)→AtSite j)
def wordZ(n:ℕ)(j:ZMod 1009):ℂ:=if h:j.val<504 then fullWord P n ⟨j.val,h⟩ else 0
lemma word_cast(n:ℕ)(j:ℤ):wordZ P n (j:ZMod 1009)=wrapped P n j:=by
 have vz:(j:ZMod 1009).val=(j%1009).toNat:=by
  have a:=ZMod.val_intCast (n:=1009) j
  exact_mod_cast congrArg Int.toNat a
 unfold wordZ wrapped;split_ifs with h g g
 · congr 2 <;> exact Fin.ext vz
 · omega
 · omega
 · rfl
lemma x_graph(c:Bool)(n:ℕ)(j:ℤ):
 graph954 c n (wordZ P (n+1)) (j:ZMod 1009)=
 convolution c n (1009/954) (fun k=>wrapped P (n+1) (j-(-k))):=by
 unfold graph954 convolution
 rw[←Equiv.tsum_eq (Equiv.neg ℤ) (fun l:ℤ=>actualCoefficient c n (1009/954) l*wrapped P (n+1) (j-(-l)))]
 simp only[Equiv.neg_apply,neg_neg,←Int.cast_sub,word_cast]
lemma x_low(c:Bool)(n:Fin 15)(j:ℤ):
 graph954 c n.val (wordZ P (n.val+1)) (j:ZMod 1009)=
 ∑'l:ℤ,termKernel c n l*wrapped P (n.val+1) (j-l):=by
 unfold graph954
 simp only[true_phys,←Int.cast_sub,word_cast]
 rfl
/-- Complete, not truncated: the physical 15 retained orders and the infinite
higher-order part equal a single absolutely convergent series of genuine
finite cyclic convolution rows for the original point distribution. -/
theorem actual_all_graph (c:Bool)(j:ℤ)
 (total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2):
 HasSum (fun n:ℕ=>graph954 c n (wordZ P (n+1)) (j:ZMod 1009)) (actualNL P c j):=by
 rcases Operator.true_parameters 4 with ⟨ap,au,dd,_⟩
 have H:=(complete_tail c ap.le au dd (fun b k=>wrapped P b (j-(-k)))
  (fun b bh k=>wrapped_high P total b bh _)).1.of_norm.hasSum
 rw[←hasSum_nat_add_iff' 15]
 unfold actualNL
 have l:(∑n∈range 15,graph954 c n (wordZ P (n+1)) (j:ZMod 1009))=
   ∑n:Fin 15,∑'l:ℤ,termKernel c n l*wrapped P (n.val+1) (j-l):=by
  rw[←Fin.sum_univ_eq_sum_range]
  exact sum_congr rfl (fun n _=>x_low P c n j)
 rw[l,add_sub_cancel_left]
 convert H using 1
 funext k
 rw[x_graph,Nat.add_comm k 15,show 15+k+1=16+k by omega]
 rfl
#print axioms actual_all_graph
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
