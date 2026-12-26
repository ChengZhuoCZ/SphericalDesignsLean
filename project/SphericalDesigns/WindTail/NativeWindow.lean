import SphericalDesigns.WindTail.RingScalar
import SphericalDesigns.WindTail.ScalarError
namespace SphericalDesigns.Mask.Tail
open Finset Real MeasureTheory Sample Coefficients SphericalDesigns.Wind SphericalDesigns.Polar SphericalDesigns.Construction.MeridianFourier
noncomputable section
set_option maxHeartbeats 900000
def slack (L n:ℕ)(z s:Shift (2*n+1))(V:ℝ→ℝ):ℝ:=
 mesh L (2*n+1)/2*ringScalar L n z s V+
 4*(15/100000)*(∫y in (0:ℝ)..π*L,V y)-
 70/1000*(98/100)^2*(∫y in (0:ℝ)..π*L,ramp (π*L) y*wScale L y*V y)
lemma slack_add (L n:ℕ)(z s:Shift (2*n+1)){v u:ℝ→ℝ}(cv:Continuous v)(cu:Continuous u):
 slack L n z s (v+u)=slack L n z s v+slack L n z s u:=by
 let T:=π*L;let W:=fun y=>ramp T y*wScale L y
 have cw:Continuous W:=by dsimp[W,ramp,wScale];fun_prop
 have A:ringScalar L n z s (v+u)=ringScalar L n z s v+ringScalar L n z s u:=by
  unfold ringScalar;rw[←sum_add_distrib];apply sum_congr rfl;intro j _;simp only[Pi.add_apply];ring
 simp only[slack,A,Pi.add_apply,mul_add]
 change _+4*(15/100000)*(∫y in (0:ℝ)..T,v y+u y)-70/1000*(98/100)^2*(∫y in (0:ℝ)..T,W y*v y+W y*u y)=_
 rw[intervalIntegral.integral_add (cv.intervalIntegrable ..) (cu.intervalIntegrable ..),
    intervalIntegral.integral_add ((cw.mul cv).intervalIntegrable ..) ((cw.mul cu).intervalIntegrable ..)]
 dsimp only[T,W];ring
theorem native_scalar_window {r k L n:ℕ}(large:950≤L)(top:r+2+k<L)(high:310≤r+2)(lm:L<2*n+1)
 (al:661/1250≤((2*n+1:ℕ):ℝ)/L/2)(ah:((2*n+1:ℕ):ℝ)/L≤1060/1000)
 (w:Fin (k+1)→ℂ)(z s:Shift (2*n+1))(hz:∀j,|z j|≤Z)(hs:∀j,|s j|≤S):
 let F:=gDensity r k L w;let T:=π*L
 21/10000*(∫y in (0:ℝ)..T,ramp T y*wScale L y*F y)≤
 mesh L (2*n+1)/50*ringScalar L n z s F+1/1000000*nativeEnergy (r+1) k w:=by
 let re:=fun i=>(w i).re;let im:=fun i=>(w i).im
 let v:=fun (a:Fin (k+1)→ℝ)(b:Bool)(y:ℝ)=>(scalarProfile r k L a b y)^2
 have each(a:Fin (k+1)→ℝ)(b:Bool):Continuous (v a b) ∧ 0≤slack L n z s (v a b):=by
  obtain ⟨A,_,e⟩:=scalar_representation top high a b
  dsimp only[v];rw[e];constructor
  · exact (cont_profile ..).pow _
  · exact sub_nonneg.mpr (weighted_pairs (by exact_mod_cast large) lm (le_refl L) al ah (sineParity (r+1)) A z s hz hs)
 have G:gDensity r k L w=(v re false+v re true)+(v im false+v im true):=by
  funext y;simp only[Pi.add_apply,gDensity,modeDensity,real_im_energy,v,scalarProfile,fieldPair,Bool.false_eq_true,ite_false,ite_true,re,im];ring
 have W:0≤slack L n z s (gDensity r k L w):=by
  rw[G,slack_add L n z s (v:=v re false+v re true) (u:=v im false+v im true) ((each re false).1.add (each re true).1) ((each im false).1.add (each im true).1),
   slack_add L n z s (each re false).1 (each re true).1,slack_add L n z s (each im false).1 (each im true).1]
  exact add_nonneg (add_nonneg (each re false).2 (each re true).2) (add_nonneg (each im false).2 (each im true).2)
 have err:=scalar_error top high large w
 let T:=π*L;let R:=∫y in (0:ℝ)..T,ramp T y*wScale L y*gDensity r k L w y
 have lp:0<(L:ℝ):=by exact_mod_cast (by omega:0<L)
 have rp:0≤R:=by
  apply intervalIntegral.integral_nonneg (mul_nonneg pi_pos.le lp.le)
  intro y hy;have q:=mul_nonneg lp.le (sin_nonneg_of_nonneg_of_le_pi (div_nonneg hy.1 lp.le) ((div_le_iff₀ lp).2 hy.2))
  have G0:0≤gDensity r k L w y:=by rw[G];dsimp only[Pi.add_apply,v];positivity
  exact mul_nonneg (mul_nonneg (le_max_left ..) q) G0
 unfold slack at W
 change _+4*(15/100000)*(∫y in (0:ℝ)..T,gDensity r k L w y)-70/1000*(98/100)^2*R≥0 at W
 change 4/100*(4*(15/100000))*(∫y in (0:ℝ)..T,gDensity r k L w y)≤_ at err
 change 21/10000*R≤_
 linarith only[W,err,rp]
#print axioms native_scalar_window
end
end SphericalDesigns.Mask.Tail
