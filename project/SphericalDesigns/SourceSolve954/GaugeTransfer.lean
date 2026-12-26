import SphericalDesigns.SourceSolve954.ExteriorCharacter
import SphericalDesigns.LatitudeReflectionCosine
import SphericalDesigns.Box954.ActualAngles954
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Real Complex Finset Full SphericalDesigns.Construction.BoxFFT
noncomputable section
set_option maxHeartbeats 650000
lemma lin_two(r u:ℝ)(A B C D X Y:ℂ):
 linFrequency r u (A*X+B*Y) (C*X+D*Y)=
 linFrequency r u A C*X+linFrequency r u B D*Y:=by unfold linFrequency;ring
lemma reflect_basis(r u:ℝ)(X Y:ℂ):
 reflected r u (colX true) (colY true)*X+
 reflected r u (colX false) (colY false)*Y=reflected r u X Y:=by
 simp only[colX,colY,ite_true,Bool.false_eq_true,ite_false,reflected];ring
lemma reflected_analytic(v:Node→ℝ){k:ℤ}(band:-953≤k∧k≤953):
 let b:=center954 k
 let u:ℝ:=(k:ℝ)/954
 linFrequency (1/2) u (read954 b (fun z=>body true z.val v)) (read954 b (fun z=>body false z.val v))=
 phiP ((k:ℝ)/1009)*reflected (1/2) u (read954 b (gaugeWord true v)) (read954 b (gaugeWord false v)):=by
 dsimp only
 obtain ⟨a,b,t⟩:=centered954 band
 have A:(-504:ℝ)≤(center954 k:ℝ):=by exact_mod_cast a
 have B:(center954 k:ℝ)≤504:=by exact_mod_cast b
 have K:(-953:ℝ)≤(k:ℝ):=by exact_mod_cast band.1
 have K':(k:ℝ)≤953:=by exact_mod_cast band.2
 have H:(k:ℝ)=(center954 k:ℝ)+1009*(coset954 k:ℝ):=by exact_mod_cast t
 have E:(center954 k:ℝ)/1009+(coset954 k:ℝ)=(k:ℝ)/1009:=by linarith
 have ratio:Operator.realRatio 4=(1009/954:ℝ):=by norm_num[Operator.realRatio,Transition.Mass.frequency,Transition.Mass.period]
 have F:Operator.realRatio 4*((center954 k:ℝ)/1009+(coset954 k:ℝ))=(k:ℝ)/954:=by rw[E,ratio];ring
 have hc:((center954 k:ℝ)/1009)∈Set.Icc (-(1/2):ℝ) (1/2):=⟨by linarith,by linarith⟩
 have ic:|Operator.realRatio 4*((center954 k:ℝ)/1009+(coset954 k:ℝ))|≤1:=by rw[F,abs_le];constructor<;>linarith
 have one(c:Bool):=reflection_symbol c (a:=Operator.realRatio 4) (by rw[ratio];norm_num)
  (BoxFFT.inh 4) hc (coset954 k) ic
 simp_rw[F,E] at one
 rw[true_body_read true v hc,true_body_read false v hc,lin_two,one,one,mul_assoc,mul_assoc,←mul_add,reflect_basis]
def gaugeIx(c:Bool)(p:Fin 505):Node:=given c ⟨p.val,by have m:=g_id;omega⟩
def gaugeVal(c:Bool)(v:Node→ℝ)(p:Fin 505):ℝ:=sgn (gaugeIx c p)*v (gaugeIx c p)
lemma gauge_at(c:Bool)(v:Node→ℝ)(p:Fin 505):
 gaugeWord c v (p.val:ZMod 1009)=(gaugeVal c v p:ℂ):=by
 have u:p.val<1009:=by omega
 have e:(p.val:ZMod 1009).val=p.val:=ZMod.val_natCast_of_lt u
 unfold gaugeWord;rw[dif_pos (by rw[e];have g:=g_id;omega)]
 have h1:(p.val:ZMod 1009).val<middle 4+250:=by rw[e];have hp:=g_id;omega
 have h2:p.val<middle 4+250:=by have hp:=g_id;omega
 have t:(⟨(p.val:ZMod 1009).val,h1⟩:Fin (middle 4+250))=⟨p.val,h2⟩:=Fin.ext e
 unfold gaugeVal gaugeIx
 rw[t]
lemma read_gauge(c:Bool)(v:Node→ℝ)(b:ℤ):
 read954 b (gaugeWord c v)=∑p:Fin 505,chi954 b (p.val:ZMod 1009)*(gaugeVal c v p:ℂ):=by
 change (∑z:Fin (505+504),chi954 b z*gaugeWord c v z)=_
 rw[Fin.sum_univ_add]
 have on(p:Fin 505):gaugeWord c v (p.castAdd 504)=(gaugeVal c v p:ℂ):=by
   have e:(p.castAdd 504:ZMod 1009)=(p.val:ZMod 1009):=by
    apply Fin.ext;change p.val=p.val%1009;exact (Nat.mod_eq_of_lt (by omega)).symm
   rw[e,gauge_at]
 have off(p:Fin 504):gaugeWord c v (p.natAdd 505)=0:=by
   unfold gaugeWord;rw[dif_neg];change ¬505+p.val<middle 4+250;rw[g_id];omega
 simp only[on,off,mul_zero,sum_const_zero,add_zero]
 apply sum_congr rfl;intro p _
 have e:(p.castAdd 504:ZMod 1009)=(p.val:ZMod 1009):=by
    apply Fin.ext;change p.val=p.val%1009;exact (Nat.mod_eq_of_lt (by omega)).symm
 rw[e]
/-- The inverse's artificial gauges are supported at exactly 505 folded
coordinates, not 504. Their pre-reflection real value at p=504 remains in
this formula, and must not be silently identified with latitude group 503. -/
theorem true_gauge_read(v:Node→ℝ){k:ℤ}(band:-953≤k∧k≤953):
 let b:=center954 k
 let u:ℝ:=(k:ℝ)/954
 linFrequency (1/2) u (read954 b (fun z=>body true z.val v)) (read954 b (fun z=>body false z.val v))=
 ∑p:Fin 505,chi954 b (p.val:ZMod 1009)*(phiP ((k:ℝ)/1009)*
    reflected (1/2) u (gaugeVal true v p:ℂ) (gaugeVal false v p:ℂ)):=by
 dsimp only;rw[reflected_analytic v band,read_gauge,read_gauge]
 unfold reflected;rw[Finset.mul_sum,Finset.mul_sum,←Finset.sum_add_distrib,Finset.mul_sum]
 apply sum_congr rfl;intro p _;ring
#print axioms true_gauge_read
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
