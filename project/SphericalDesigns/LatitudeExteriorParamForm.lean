import SphericalDesigns.LatitudeParamGrid
namespace SphericalDesigns.Construction.BoxFFT.Param
open Real Complex Finset
open Latitude.Kernel
noncomputable section
set_option maxHeartbeats 2400000
def line(s fixed:Bool)(a:ℝ)(k:ℕ):ℂ:=waveSum s a (transArg fixed) (weighted k)
def twodiff (s fixed:Bool)(a:ℝ)(j:Node):ℝ:=
  let x:=u j
  Latitude.blend x * tf s (a*(if fixed then 1/2 else x-1/2)) -
    (1-Latitude.blend x) * tf s (a*(if fixed then 1/2 else x+1/2))
lemma line_sum(s fixed:Bool)(a:ℝ)(k:ℕ):line s fixed a k=(1024:ℂ)⁻¹*∑j:Node,osc k j*(twodiff s fixed a j:ℂ):=by
 unfold line waveSum
 rw[Fintype.sum_prod_type,Fintype.sum_bool,←Finset.sum_add_distrib,Finset.mul_sum]
 apply sum_congr rfl;intro j _
 simp only[weighted,transArg,share,bend,twodiff,Bool.false_eq_true,ite_false,ite_true,one_mul,neg_one_mul]
 push_cast;ring
def linearC(r c:Bool)(S C F:ℂ):ℂ:=
 if r=c then S else if r then 2*I*(C-F) else I/2*(C+F)
theorem pointC (r c:Bool)(a:ℝ){d:Real.sin (a/2)≠0}(j:Node):
 Operator.blendF (exteriorActual r c a) (u j)=
   (Real.sin (a/2):ℂ)⁻¹*phiP (u j) * linearC r c (twodiff true false a j) (twodiff false false a j) (twodiff false true a j):=by
 rw[external_sample r c a (u j) d]
 have eq:u j+1-1/2=u j+1/2:=by ring
 cases r <;>cases c <;> simp only[srcReal,parityI,atom,Bool.false_eq_true,reduceCtorEq,ite_true,ite_false,linearC,twodiff,tf,eq] <;>push_cast <;>ring
lemma weighted_line(k:ℕ)(x y z:Node→ℂ)(r c:Bool):
 (1024:ℂ)⁻¹*∑j:Node,osc k j*linearC r c (x j) (y j) (z j)=
 linearC r c ((1024:ℂ)⁻¹*∑j:Node,osc k j*x j) ((1024:ℂ)⁻¹*∑j:Node,osc k j*y j) ((1024:ℂ)⁻¹*∑j:Node,osc k j*z j):=by
 cases r <;>cases c <;>simp only[linearC,Bool.false_eq_true,reduceCtorEq,ite_true,ite_false]
 all_goals try rfl
 all_goals simp only[Finset.mul_sum,←Finset.sum_sub_distrib,←Finset.sum_add_distrib];apply sum_congr rfl;intro j _;ring
theorem manuscript_exterior (r c:Bool)(a:ℝ)(d:Real.sin (a/2)≠0)(k:ℕ):
 Operator.sample (exteriorActual r c a) (ext_cont r c d) 1024 (k:ℤ)=
  (Real.sin (a/2):ℂ)⁻¹ * linearC r c (line true false a k) (line false false a k) (line false true a k):=by
 simp only[line_sum];rw[←weighted_line]
 unfold Operator.sample
 norm_num only[Nat.cast_ofNat]
 rw[←Fin.sum_univ_eq_sum_range (fun j:ℕ=>Operator.period (exteriorActual r c a) (ext_cont r c d) ((j/1024:ℝ):AddCircle (1:ℝ))*(root 1024^(-(k:ℤ)))^j) 1024]
 simp only[Nat.cast_ofNat,Finset.mul_sum]
 skip
 apply sum_congr rfl;intro j _
 rw[←center_point j.val,Operator.period_on _ (cent_rng j.isLt)]
 change _ * (Operator.blendF (exteriorActual r c a) (u j) * _) = _
 rw[pointC r c a (d:=d) j]
 simp only[osc,w,Nat.reducePow,pow_mul,zpow_neg,zpow_natCast,inv_pow];ring
end
end SphericalDesigns.Construction.BoxFFT.Param
