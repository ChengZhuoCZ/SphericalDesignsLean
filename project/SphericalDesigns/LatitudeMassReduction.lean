import SphericalDesigns.LatitudeCharacteristicMass
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Complex Finset MeasureTheory
noncomputable section
set_option maxHeartbeats 1800000
lemma tx_ct(v z y w:ℝ):Continuous (tx v z y w):=by
 have e:(fun x:ℝ=>tauFun (x-y))=tauJ y 0:=funext fun x=>(tau_zero y x).symm
 have h1:Continuous (fun x:ℝ=>tauFun (x-y)):=e ▸ cont_jet (tau_chain y) 0
 exact (h1.mul ((w_cont _).comp (continuous_id.sub continuous_const))).mul ((w_cont _).comp (continuous_id.sub continuous_const))
def four(s:Bool)(a:ℝ):ℂ × ℂ × ℂ × ℂ:=((quarter s).1/2,(quarter s).2/2,(quarter s).1/2,(quarter s).2/2)
def linear4 (q:ℂ × ℂ × ℂ × ℂ)(v₁ v₂ v₃ v₄:ℂ):ℂ:=
 q.1*v₁+(q.2.1*v₂+(q.2.2.1*v₃+q.2.2.2*v₄))
def innerChar(s:Bool)(a y w:ℝ)(k:ℤ):ℂ:=linear4 (four s a)
 (avgW (a/2) (a/2) y w k) (avgW (a/2) (-(a/2)) y w k) (avgW (-(a/2)) (a/2) y w k)
 (avgW (-(a/2)) (-(a/2)) y w k)
lemma fourier4(q:ℂ × ℂ × ℂ × ℂ)(f g h u:ℝ→ℂ)(k:ℤ)
 (cf:Continuous f)(cg:Continuous g)(ch:Continuous h)(cu:Continuous u):
 Operator.physCoeff (fun x=>linear4 q (f x) (g x) (h x) (u x)) k =
 linear4 q (Operator.physCoeff f k) (Operator.physCoeff g k) (Operator.physCoeff h k) (Operator.physCoeff u k):=by
 unfold linear4
 rw[physical_add k (continuous_const.mul cf) ((continuous_const.mul cg).add ((continuous_const.mul ch).add (continuous_const.mul cu))),
   physical_add k (continuous_const.mul cg) ((continuous_const.mul ch).add (continuous_const.mul cu)),
   physical_add k (continuous_const.mul ch) (continuous_const.mul cu)]
 simp only[physical_scale]
lemma inner_reduction(s:Bool)(a y w:ℝ)(k:ℤ): Operator.physCoeff (innerM s a y w 0) k=innerChar s a y w k:=by
 have rep:innerM s a y w 0=fun x=>linear4 (four s a)
    (tx (a/2) (a/2) y w x) (tx (a/2) (-(a/2)) y w x) (tx (-(a/2)) (a/2) y w x) (tx (-(a/2)) (-(a/2)) y w x):=by
  funext x;unfold innerM;repeat rw[zero_prod]
  rw[tau_zero,wave_zero,wave_zero,texp,texp]
  unfold linear4 four tx;simp only[quarter,Bool.false_eq_true,ite_false];ring
 rw[rep,fourier4 _ _ _ _ _ _ (tx_ct ..) (tx_ct ..) (tx_ct ..) (tx_ct ..)];unfold innerChar
 simp only[tx_coeff]
theorem mass_fourier(s:Bool){a:ℝ}(pa:0<a)(h:ℝ)(k:ℤ):
 Operator.physCoeff (fun x=>component s (pairAt a x (massSource a h))) k =
 ((h:ℂ)*basePref s/(Real.sin (a/2):ℂ))*(innerChar s a 1 0 k-innerChar s a 0 1 k):=by
 rw[←funext (mass_ident s pa h)];unfold massJet mixJ
 rw[physical_add _ (continuous_const.mul (cont_jet (innerM_chain s a 1 0) 0))
   (continuous_const.mul (cont_jet (innerM_chain s a 0 1) 0)),physical_scale,physical_scale,inner_reduction,inner_reduction];ring
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic
