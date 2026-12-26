import SphericalDesigns.TransitionFourier
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import SphericalDesigns.Interval.TrigonometricEnclosure
namespace SphericalDesigns.Construction.MeridianFourier
open Finset Set Real MeasureTheory
noncomputable section
set_option maxHeartbeats 700000
def wave (sine:Bool)(x:ℝ):ℝ:=if sine then sin x else cos x
def weight (sine:Bool)(k:ℕ):ℝ:=if k=0 then (if sine then 0 else π) else π/2
@[fun_prop] theorem wave_smooth (b:Bool)(n:WithTop ℕ∞):ContDiff ℝ n (wave b):=by cases b; exact contDiff_cos; exact contDiff_sin
@[fun_prop] theorem wave_cont (b:Bool):Continuous (wave b):=(wave_smooth b 1).continuous
private lemma cosine_char (j:ℤ): (∫x in (0:ℝ)..π,cos ((j:ℝ)*x))=if j=0 then π else 0:=by
  by_cases h:j=0
  · simp[h]
  · have nz:(j:ℝ)≠0:=by exact_mod_cast h
    rw[if_neg h,intervalIntegral.integral_comp_mul_left Real.cos nz]
    simp[integral_cos,Real.sin_int_mul_pi]

theorem inner_mode (b:Bool)(j k:ℕ):
  (∫x in (0:ℝ)..π,wave b (j*x)*wave b (k*x))=if j=k then weight b j else 0:=by
  have L:=cosine_char ((j:ℤ)-k); have R:=cosine_char ((j:ℤ)+k)
  push_cast at L R
  let g:=fun x:ℝ=>cos (((j:ℝ)-(k:ℝ))*x)
  let q:=fun x:ℝ=>cos (((j:ℝ)+(k:ℝ))*x)
  have cg:Continuous g:=by dsimp[g];fun_prop
  have cq:Continuous q:=by dsimp[q];fun_prop
  have split:(∫x in (0:ℝ)..π, 2*(wave b (j*x)*wave b (k*x)))=
      (∫x in (0:ℝ)..π,g x)+(if b then -1 else 1)*(∫x in (0:ℝ)..π,q x):=by
    rw[←intervalIntegral.integral_const_mul]
    rw[←intervalIntegral.integral_add (f:=g) (g:=fun z=>(if b then (-1:ℝ) else 1)*q z)
      (cg.intervalIntegrable ..) ((continuous_const.mul cq).intervalIntegrable ..)]
    apply intervalIntegral.integral_congr;intro x _
    dsimp[g,q];rw[sub_mul,add_mul]
    cases b
    · simpa [wave,mul_assoc] using two_mul_cos_mul_cos ((j:ℝ)*x) (k*x)
    · simpa [wave,mul_assoc,sub_eq_add_neg] using two_mul_sin_mul_sin ((j:ℝ)*x) (k*x)
  rw[intervalIntegral.integral_const_mul] at split
  change 2*(∫x in (0:ℝ)..π,wave b (j*x)*wave b (k*x))=(∫x in (0:ℝ)..π,cos (((j:ℝ)-(k:ℝ))*x))+
       _*(∫x in (0:ℝ)..π,cos (((j:ℝ)+(k:ℝ))*x)) at split
  rw[L,R] at split
  by_cases same:j=k
  · subst k;by_cases j0:j=0
    · subst j;cases b <;> norm_num[weight] at split ⊢ <;> linarith
    · have h:((j:ℤ)+j)≠0:=by omega
      cases b <;> simp[weight,j0,h] at split ⊢ <;> linarith
  · have h:((j:ℤ)+k)≠0:=by omega
    have d:((j:ℤ)-k)≠0:=by omega
    cases b <;> simp[same,h,d] at split ⊢ <;> linarith

def profile (b:Bool)(L n:ℕ)(A:ℕ→ℝ)(y:ℝ):ℝ:=∑k∈range n,A k*wave b (((k:ℝ)/L)*y)
@[fun_prop] theorem cont_profile (b:Bool)(L n:ℕ)(A:ℕ→ℝ):
    Continuous (profile b L n A):=by unfold profile;fun_prop

theorem physical_energy (b:Bool)(L n:ℕ)(lp:0<L)(A:ℕ→ℝ):
    (∫y in (0:ℝ)..π*L,(profile b L n A y)^2)=
      (L:ℝ)*∑k∈range n,(A k)^2*weight b k:=by
  let g:=fun j k:ℕ=> fun x:ℝ=>(A j*A k)*(wave b (j*x)*wave b (k*x))
  have gc (j k:ℕ):Continuous (g j k):=by dsimp[g];fun_prop
  have pull:(∫y in (0:ℝ)..π*L,(profile b L n A y)^2) =
     (L:ℝ)*(∫x in (0:ℝ)..π,(profile b L n A ((L:ℝ)*x))^2):=by
    have h:=intervalIntegral.integral_comp_mul_left (a:=(0:ℝ)) (b:=π) (f:=fun y:ℝ=>(profile b L n A y)^2)
      (c:=(L:ℝ)) (by exact_mod_cast lp.ne')
    simp only[mul_zero,smul_eq_mul] at h
    rw[h,mul_comm (L:ℝ) π];field_simp
  rw[pull];congr 1
  have expand (x:ℝ):(profile b L n A ((L:ℝ)*x))^2=∑j∈range n,∑k∈range n,g j k x:=by
    have scale (k:ℕ):((k:ℝ)/L)*((L:ℝ)*x)=k*x:=by field_simp
    simp only[profile,scale,pow_two,Finset.sum_mul, Finset.mul_sum];apply sum_congr rfl;intro j hj
    apply sum_congr rfl;intro k hk;dsimp[g];ring
  simp_rw[expand]
  rw[intervalIntegral.integral_finset_sum (fun j _=>(continuous_finset_sum _ (fun k _=>gc j k)).intervalIntegrable ..)]
  apply sum_congr rfl;intro j hj
  rw[intervalIntegral.integral_finset_sum (fun k _=>(gc j k).intervalIntegrable ..)]
  dsimp[g]
  simp_rw[intervalIntegral.integral_const_mul,inner_mode]
  rw[Finset.sum_eq_single j (fun k _ hk=>by simp[Ne.symm hk]) (by simp[hj])]
  simp[pow_two]
end
end SphericalDesigns.Construction.MeridianFourier
