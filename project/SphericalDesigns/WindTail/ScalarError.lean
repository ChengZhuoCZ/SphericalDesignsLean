import SphericalDesigns.WindTail.ScalarBudget
import SphericalDesigns.WindTail.ScalarContinuous
namespace SphericalDesigns.Mask.Tail
open Real Finset Set MeasureTheory Coefficients SphericalDesigns.Polar SphericalDesigns.Construction.MeridianFourier
noncomputable section
set_option maxHeartbeats 1300000
/-- Pole truncation in the original complex scalar masked signal, with both tangent directions. -/
theorem scalar_error {r k L:ℕ}(top:r+2+k<L)(high:310≤r+2)(hl:950≤L)(w:Fin (k+1)→ℂ):
 let I:=∫y in (0:ℝ)..π*L,gDensity r k L w y
 (4/100)*(4*(15/100000))*I≤(1/1000000)*nativeEnergy (r+1) k w:=by
 let re:=fun i=>(w i).re;let im:=fun i=>(w i).im
 let f:=fun (a:Fin (k+1)→ℝ)(b:Bool)(y:ℝ)=>(scalarProfile r k L a b y)^2
 let W:=wScale L;let T:ℝ:=π*L
 have eq:gDensity r k L w=(fun y=>f re false y+f re true y+(f im false y+f im true y)):=by
  funext y
  simp only[gDensity,modeDensity,real_im_energy,f,scalarProfile,fieldPair,Bool.false_eq_true,ite_false,ite_true,re,im];ring
 have C (a:Fin (k+1)→ℝ)(b:Bool):Continuous (f a b):=by
  obtain ⟨A,_,h⟩:=scalar_representation top high a b
  dsimp only[f];rw[h];exact (cont_profile ..).pow _
 have wc:Continuous W:=by change Continuous (wScale L);unfold wScale;fun_prop
 have comb (v:ℝ→ℝ)(cv:Continuous v):
  (∫y in (0:ℝ)..T,v y*gDensity r k L w y)=
  (∫y in (0:ℝ)..T,v y*f re false y)+(∫y in (0:ℝ)..T,v y*f re true y)+
  ((∫y in (0:ℝ)..T,v y*f im false y)+(∫y in (0:ℝ)..T,v y*f im true y)):=by
   rw[eq];simp only[mul_add]
   have P(a:Fin (k+1)→ℝ)(b:Bool):Continuous (fun y=>v y*f a b y):=cv.mul (C a b)
   rw[intervalIntegral.integral_add (((P re false).add (P re true)).intervalIntegrable ..) (((P im false).add (P im true)).intervalIntegrable ..),
    intervalIntegral.integral_add ((P re false).intervalIntegrable ..) ((P re true).intervalIntegrable ..),
    intervalIntegral.integral_add ((P im false).intervalIntegrable ..) ((P im true).intervalIntegrable ..)]
 have P:=comb (fun _=>1) continuous_const
 simp only[one_mul] at P
 have Q:=comb W wc
 have a:=scalar_unweighted top high hl re false;have b:=scalar_unweighted top high hl re true
 have c:=scalar_unweighted top high hl im false;have d:=scalar_unweighted top high hl im true
 change (∫y in (0:ℝ)..T,f re false y)≤22/1000*∫y in (0:ℝ)..T,W y*f re false y at a
 change (∫y in (0:ℝ)..T,f re true y)≤22/1000*∫y in (0:ℝ)..T,W y*f re true y at b
 change (∫y in (0:ℝ)..T,f im false y)≤22/1000*∫y in (0:ℝ)..T,W y*f im false y at c
 change (∫y in (0:ℝ)..T,f im true y)≤22/1000*∫y in (0:ℝ)..T,W y*f im true y at d
 have S:=scalar_total top high w
 change (∫y in (0:ℝ)..T,W y*gDensity r k L w y)≤1051/1000*nativeEnergy (r+1) k w at S
 dsimp only;change (4/100)*(4*(15/100000))*(∫y in (0:ℝ)..T,gDensity r k L w y)≤_
 linarith only[a,b,c,d,P,Q,S,enPos (r+1) k w]
#print axioms scalar_error
end
end SphericalDesigns.Mask.Tail
