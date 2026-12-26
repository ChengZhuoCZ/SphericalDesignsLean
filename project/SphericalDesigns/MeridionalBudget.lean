import SphericalDesigns.MeridionalBernstein
namespace SphericalDesigns.Construction.MeridianFourier
open Set Real MeasureTheory Finset
open Transition
noncomputable section
lemma reflected_deriv (n:ℕ)(f:ℝ→ℝ)(y T:ℝ):
    iteratedDeriv n (fun x=>f (T-x)) y=(-1:ℝ)^n*iteratedDeriv n f (T-y):=by
  change iteratedDeriv n (fun x=>(fun u=>f (T+u)) (-x)) y=_
  rw[iteratedDeriv_comp_neg n (fun u=>f (T+u)) y,iteratedDeriv_comp_const_add];rfl

/-- p.20 plus the transition p.27: the arbitrary-degree continuous budget,
proven for the actual real finite trigonometric series at the physical
frequency scale. Both endpoint hypotheses are just vanishing through order p−1,
not a Taylor or a derivative-energy estimate supplied by the caller. -/
theorem fourier_budget (b:Bool)(L:ℕ)(hl:950≤L)(A:ℕ→ℝ)(zero:b=true → A 0=0)(i:Fin 4)
    (van:∀j<poleOrd i,iteratedDeriv j (profile b L L A) 0=0 ∧
                          iteratedDeriv j (profile b L L A) (π*L)=0):
    let f:=fun y=>(profile b L L A y)^2;let P:=π*L;let a:=polarLimit L i
    let w:=fun y=>PolarSampling.weight L y*f y
    (∫y in 0..P,f y)≤(poleCost i:ℝ)*((∫y in 0..a,w y)+(∫y in P-a..P,w y))+
       (centralCost i:ℝ)*(∫y in a..P-a,w y):=by
  let U:=profile b L L A;let T:=π*L;let E:=∫y in 0..T,(U y)^2;let p:=poleOrd i
  dsimp only
  apply actual_split_budget i (by exact_mod_cast hl) (fun y=>U y^2) ((cont_profile ..).pow 2) (fun y=>sq_nonneg _)
  dsimp only;intro x hx
  have der (y:ℝ):(iteratedDeriv p U y)^2 ≤ 2/π*E:=bernstein b L p (by omega) A zero y
  have reflect (y:ℝ):(iteratedDeriv p (fun x=>U (T-x)) y)^2 ≤ 2/π*E:=by
    rw[reflected_deriv,mul_pow,←pow_mul, Nat.mul_comm p 2,pow_mul];simpa using der (T-y)
  have smooth:ContDiff ℝ (p:ℕ) U:=smooth_profile ..
  have north:=taylor_vanishing p smooth (fun j h=>(van j h).1) der hx.1
  have south:=taylor_vanishing p (show ContDiff ℝ (p:ℕ) (fun x:ℝ=>U (T-x)) by fun_prop)
    (fun j h=>by rw[reflected_deriv,sub_zero,(van j h).2,mul_zero]) reflect hx.1
  change U x^2≤2*E/(π*(p.factorial:ℝ)^2)*x^(2*p) ∧ U (T-x)^2≤2*E/(π*(p.factorial:ℝ)^2)*x^(2*p)
  convert And.intro north south using 2 <;> ring
end
end SphericalDesigns.Construction.MeridianFourier
