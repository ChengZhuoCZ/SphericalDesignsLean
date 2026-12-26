import SphericalDesigns.WindTail.ScalarProfile
import SphericalDesigns.WindTail.NegativeGrid
namespace SphericalDesigns.Mask.Tail
open Real Finset Set MeasureTheory Coefficients SphericalDesigns.Polar SphericalDesigns.Construction.MeridianFourier
noncomputable section
set_option maxHeartbeats 1200000
def modeDensity(r k L:ℕ)(w:Fin (k+1)→ℂ)(y:ℝ):ℝ:=modePoint (m:=r+1) L (y/L) w
def gDensity(r k L:ℕ)(w:Fin (k+1)→ℂ)(y:ℝ):ℝ:=Bwin (xScale (r+2) L y)^2*modeDensity r k L w y
theorem mode_cont(r k L:ℕ)(w:Fin (k+1)→ℂ):Continuous (modeDensity r k L w):=by
 have C (a:Fin (k+1)→ℝ):Continuous (fieldPair r k L a false):=by
   change Continuous (fun y:ℝ=>(Nsum r k a (y/L)/L)^2+(Esum r k a (y/L)/L)^2)
   exact ((((native_field_cont ..).1.comp (continuous_id.div_const _)).div_const _).pow 2).add
    ((((native_field_cont ..).2.comp (continuous_id.div_const _)).div_const _).pow 2)
 have F:modeDensity r k L w=fieldPair r k L (fun i=>(w i).re) false+fieldPair r k L (fun i=>(w i).im) false:=by
  funext z;exact real_im_energy r k L w z
 rw[F];exact (C _).add (C _)
theorem g_cont {r k L:ℕ}(top:r+2+k<L)(mass:310≤r+2)(w:Fin (k+1)→ℂ):Continuous (gDensity r k L w):=by
 let re:=fun i=>(w i).re;let im:= fun i=>(w i).im
 have C (a:Fin (k+1)→ℝ)(b:Bool):Continuous (scalarProfile r k L a b):=by
   obtain ⟨A,_,ha⟩:=scalar_representation top mass a b;rw[ha];exact cont_profile ..
 have eq:gDensity r k L w=(fun y=>(scalarProfile r k L re false y)^2+(scalarProfile r k L re true y)^2+
   ((scalarProfile r k L im false y)^2+(scalarProfile r k L im true y)^2)):=by
   funext y
   simp only[gDensity,modeDensity,real_im_energy,scalarProfile,fieldPair,
    Bool.false_eq_true,ite_false,ite_true,re,im];ring
 rw[eq];exact (((C re false).pow 2).add ((C re true).pow 2)).add (((C im false).pow 2).add ((C im true).pow 2))
theorem mode_total {r k L:ℕ}(lp:0<L)(w:Fin (k+1)→ℂ):
 (∫y in (0:ℝ)..π*L,wScale L y*modeDensity r k L w y)=nativeEnergy (r+1) k w:=by
 have W:Continuous (wScale L):=by unfold wScale;fun_prop
 have C (a:Fin (k+1)→ℝ): Continuous fun y=>wScale L y*fieldPair r k L a false y:=by
  apply W.mul;unfold fieldPair
  simp only[Bool.false_eq_true,ite_false,scaledField]
  exact ((((native_field_cont ..).1.comp (continuous_id.div_const _)).div_const _).pow 2).add
    ((((native_field_cont ..).2.comp (continuous_id.div_const _)).div_const _).pow 2)
 simp_rw[modeDensity,real_im_energy,mul_add]
 rw[intervalIntegral.integral_add ((C _).intervalIntegrable ..) ((C _).intervalIntegrable ..)]
 change (∫y in (0:ℝ)..π*L,wScale L y*((scaledField L (Nsum r k (fun i=>(w i).re)) y)^2+(scaledField L (Esum r k (fun i=>(w i).re)) y)^2))+
  (∫y in (0:ℝ)..π*L,wScale L y*((scaledField L (Nsum r k (fun i=>(w i).im)) y)^2+(scaledField L (Esum r k (fun i=>(w i).im)) y)^2))=_
 rw[scaled_field_energy lp,scaled_field_energy lp]
 have D:=mixed_orthogonality (r+1) k w
 change nativeEnergy (r+1) k w = _ at D
 simpa only[Complex.normSq_apply,←sq,sum_add_distrib,mul_add] using D.symm
#print axioms mode_total
end
end SphericalDesigns.Mask.Tail
