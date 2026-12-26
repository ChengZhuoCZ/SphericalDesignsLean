import SphericalDesigns.PolarTrueCells
import SphericalDesigns.TransitionMass
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid
open Real Complex SphereCert.Support BoxFFT
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 1024
def qL(i:Fin 50):ℚ:=Transition.Mass.period i
def qM(i:Fin 50):ℚ:=Transition.Mass.frequency (Transition.Mass.period i)
def param (i:Fin 50):Expr:=xE (qL i) (qM i)
def paramValid(i:Fin 50):Bool:=let b:=(param i).box
 (param i).check && decide (0<b.lo ∧ 2*b.hi<3*Q300)
private theorem p0:∀j:Fin 5,paramValid ⟨0+j.val,by have:=j.isLt;omega⟩ = true:=by decide +kernel
private theorem p1:∀j:Fin 5,paramValid ⟨5+j.val,by have:=j.isLt;omega⟩ = true:=by decide +kernel
private theorem p2:∀j:Fin 5,paramValid ⟨10+j.val,by have:=j.isLt;omega⟩ = true:=by decide +kernel
private theorem p3:∀j:Fin 5,paramValid ⟨15+j.val,by have:=j.isLt;omega⟩ = true:=by decide +kernel
private theorem p4:∀j:Fin 5,paramValid ⟨20+j.val,by have:=j.isLt;omega⟩ = true:=by decide +kernel
private theorem p5:∀j:Fin 5,paramValid ⟨25+j.val,by have:=j.isLt;omega⟩ = true:=by decide +kernel
private theorem p6:∀j:Fin 5,paramValid ⟨30+j.val,by have:=j.isLt;omega⟩ = true:=by decide +kernel
private theorem p7:∀j:Fin 5,paramValid ⟨35+j.val,by have:=j.isLt;omega⟩ = true:=by decide +kernel
private theorem p8:∀j:Fin 5,paramValid ⟨40+j.val,by have:=j.isLt;omega⟩ = true:=by decide +kernel
private theorem p9:∀j:Fin 5,paramValid ⟨45+j.val,by have:=j.isLt;omega⟩ = true:=by decide +kernel
theorem paramGood(i:Fin 50):paramValid i=true:=by
 have hi:=i.isLt
 have bd:i.val/5<10:=by omega
 generalize eq:i.val/5=k at bd
 interval_cases k
 · have e:i=⟨0+i.val%5,by omega⟩:=Fin.ext (by change i.val=0+i.val%5;omega)
   exact e ▸ p0 ⟨i.val%5,by omega⟩
 · have e:i=⟨5+i.val%5,by omega⟩:=Fin.ext (by change i.val=5+i.val%5;omega)
   exact e ▸ p1 ⟨i.val%5,by omega⟩
 · have e:i=⟨10+i.val%5,by omega⟩:=Fin.ext (by change i.val=10+i.val%5;omega)
   exact e ▸ p2 ⟨i.val%5,by omega⟩
 · have e:i=⟨15+i.val%5,by omega⟩:=Fin.ext (by change i.val=15+i.val%5;omega)
   exact e ▸ p3 ⟨i.val%5,by omega⟩
 · have e:i=⟨20+i.val%5,by omega⟩:=Fin.ext (by change i.val=20+i.val%5;omega)
   exact e ▸ p4 ⟨i.val%5,by omega⟩
 · have e:i=⟨25+i.val%5,by omega⟩:=Fin.ext (by change i.val=25+i.val%5;omega)
   exact e ▸ p5 ⟨i.val%5,by omega⟩
 · have e:i=⟨30+i.val%5,by omega⟩:=Fin.ext (by change i.val=30+i.val%5;omega)
   exact e ▸ p6 ⟨i.val%5,by omega⟩
 · have e:i=⟨35+i.val%5,by omega⟩:=Fin.ext (by change i.val=35+i.val%5;omega)
   exact e ▸ p7 ⟨i.val%5,by omega⟩
 · have e:i=⟨40+i.val%5,by omega⟩:=Fin.ext (by change i.val=40+i.val%5;omega)
   exact e ▸ p8 ⟨i.val%5,by omega⟩
 · have e:i=⟨45+i.val%5,by omega⟩:=Fin.ext (by change i.val=45+i.val%5;omega)
   exact e ▸ p9 ⟨i.val%5,by omega⟩
theorem xs_positive_small(i:Fin 50):0<xStar (qL i) (winH (qL i) (qM i)) (1/(qL i:ℝ)) ∧
 xStar (qL i) (winH (qL i) (qM i)) (1/(qL i:ℝ))<3/2:=by
 have k:=paramGood i
 obtain ⟨u,v⟩:=Bool.and_eq_true_iff.mp k
 obtain ⟨v1,v2⟩:=of_decide_eq_true v
 have h:=Expr.sound (param i) u
 have l:(qL i:ℚ)≠0:=by unfold qL Transition.Mass.period;positivity
 have m:(qM i:ℚ)≠0:=by unfold qM Transition.Mass.frequency;positivity
 rw[show (param i).val=xStar (qL i) (winH (qL i) (qM i)) (1/(qL i:ℝ)) from xs_eq l m] at h
 have q0:(0:ℝ)<Q300:=by exact_mod_cast (show 0<Q300 by decide)
 have p:0<(((param i).box.lo:ℤ):ℝ):=by exact_mod_cast v1
 have s:2*(((param i).box.hi:ℤ):ℝ)<3*(Q300:ℝ):=by exact_mod_cast v2
 have hl:=h.1;have hu:=h.2;push_cast at hl hu
 constructor
 · by_contra! hn;linarith[mul_nonpos_of_nonneg_of_nonpos q0.le hn]
 · by_contra! hn;nlinarith[mul_nonneg q0.le (sub_nonneg.mpr hn)]
#print axioms xs_positive_small
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid
