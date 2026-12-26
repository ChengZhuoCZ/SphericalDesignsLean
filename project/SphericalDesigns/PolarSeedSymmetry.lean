import SphericalDesigns.Polar954Seed
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid
open Real Complex BoxFFT SphereCert.Support
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 600000
theorem even_raw (L H e u:ℝ):rawD L H e (-u)=rawD L H e u:=by
 unfold rawD;rw[neg_div,Real.cos_neg];rw[show e+ -u=e-u by ring,show e- -u=e+u by ring,neg_sq];simp only[neg_mul,sub_neg_eq_add];ring
theorem reflected_raw (L a x:ℝ):gRaw L a (-x)=conj (gRaw L a x):=by
 by_cases z:x=0
 · subst x;simp[gRaw]
 unfold gRaw
 rw[if_neg (neg_ne_zero.mpr z),if_neg z,show a*(-x)= -(a*x) by ring,even_raw]
 have negang:-(3/2:ℝ)*π*(-x)= -(-(3/2)*π*x):=by ring
 rw[negang];simp only[thetaPhase,Real.cos_neg,Real.sin_neg,map_mul,map_add,map_neg,Complex.conj_I,
  Complex.conj_ofReal,Complex.ofReal_neg,div_neg,neg_mul, mul_neg,neg_neg]
def broad(v:ℤ):ZBox:=⟨10^8*(v-2),10^8*(v+2)⟩
def broadC(v:ℤ×ℤ):Box:=⟨broad v.1,broad v.2⟩
lemma box_given {z:ℂ}{v:ℤ×ℤ}(h:‖z-number v‖≤2/10^12):Holds B (broadC v) z:=by
 have r: |z.re-(v.1:ℝ)/10^12|≤2/10^12:= (Complex.abs_re_le_norm _).trans h
 have i: |z.im-(v.2:ℝ)/10^12|≤2/10^12:= (Complex.abs_im_le_norm _).trans h
 obtain ⟨r0,r1⟩:=abs_le.mp r;obtain ⟨i0,i1⟩:=abs_le.mp i
 constructor <;> constructor <;> dsimp[broadC,broad,ZBox.Holds,B,precision] <;> push_cast <;> linarith
#print axioms reflected_raw
#print axioms box_given
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid
