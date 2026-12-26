import SphericalDesigns.LatitudeCyclicTest
import SphericalDesigns.LatitudeOperatorPhysical
import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
namespace SphericalDesigns.Construction.Latitude.Kernel
open Complex Real Finset
noncomputable section
set_option maxHeartbeats 650000
def center954(k:ℤ):ℤ:=if k< -504 then k+1009 else if 504<k then k-1009 else k
def coset954(k:ℤ):ℤ:=if k< -504 then -1 else if 504<k then 1 else 0
def chi954(b:ℤ)(j:ZMod 1009):ℂ:=ZMod.stdAddChar ((b:ZMod 1009)*j)
lemma chi_add(b:ℤ)(u v:ZMod 1009):chi954 b (u+v)=chi954 b u*chi954 b v:=by
 unfold chi954;rw[mul_add,AddChar.map_add_eq_mul]
lemma chi_int(b k:ℤ):chi954 b (k:ZMod 1009)=phase k ((b:ℝ)/1009):=by
 unfold chi954 phase freq;rw[←Int.cast_mul,ZMod.stdAddChar_coe];congr 1;push_cast;ring
lemma centered954{k:ℤ}(w:-953≤k ∧ k≤953): -504≤center954 k ∧ center954 k≤504 ∧
 k=center954 k+1009*coset954 k:=by
 unfold center954 coset954;split_ifs <;>omega
def graph954 (s:Bool)(n:ℕ)(v:ZMod 1009→ℂ)(j:ZMod 1009):ℂ:=
 ∑'l:ℤ,actualCoefficient s n (1009/954) (-l)*v (j-(l:ZMod 1009))
def read954(b:ℤ)(v:ZMod 1009→ℂ):ℂ:=∑j,chi954 b j*v j
theorem mode_graph954(s:Bool)(n:ℕ)(v:ZMod 1009→ℂ){k:ℤ}(band:-953≤k ∧ k≤953):
 read954 (center954 k) (graph954 s n v)=
  component s (kernelPair (1009/954) ((center954 k:ℝ)/1009) (source n))*read954 (center954 k) v:=by
 have h:=centered954 band
 have hz:Real.sin ((1009/954)/2)>1/2:=by
  have d:=Operator.true_parameters 4
  exact d.2.2.1
 apply concrete_cyclic_symbol (fun l:ℤ=>(l:ZMod 1009)) (chi954 (center954 k)) v s n (by norm_num) (by norm_num) hz
 · have a:(-504:ℝ)≤(center954 k:ℝ):=by exact_mod_cast h.1
   have b:((center954 k:ℤ):ℝ)≤504:=by exact_mod_cast h.2.1
   constructor <;>linarith only[a,b]
 · exact chi_add _
 · exact chi_int _
/-- The physical nonlinear action at all 1,907 signed integer order labels.
Both ±953 endpoints are included; no high-frequency alias has been dropped. -/
theorem nonlinearity_mode954(n:ℕ)(v:ZMod 1009→ℂ){k:ℤ}(band:-953≤k ∧ k≤953):
 linFrequency (1/2) ((k:ℝ)/954) (read954 (center954 k) (graph954 true n v))
    (read954 (center954 k) (graph954 false n v))=
 source n ((k:ℝ)/954)*read954 (center954 k) v:=by
 have h:=centered954 band
 have e:(k:ℝ)/954=(1009/954)*((center954 k:ℝ)/1009+(coset954 k:ℝ)):=by
  have t: (k:ℝ)=(center954 k:ℝ)+1009*(coset954 k:ℝ):=by exact_mod_cast h.2.2
  linarith only[t]
 have hz:=Operator.true_parameters 4
 have d:Real.sin ((1009/954)/2)≠0:=by have p:(1/2:ℝ)<Real.sin ((1009/954)/2):=hz.2.2.1;linarith
 have hx:((center954 k:ℝ)/1009)∈Set.Icc (-(1/2):ℝ) (1/2):=by
   have a:(-504:ℝ)≤(center954 k:ℝ):=by exact_mod_cast h.1
   have b:(center954 k:ℝ)≤504:=by exact_mod_cast h.2.1
   constructor <;>linarith
 have hu:|((1009/954:ℝ)*((center954 k:ℝ)/1009+(coset954 k:ℝ)))|≤1:=by
   rw[←e,abs_le]
   have a:(-953:ℝ)≤(k:ℝ):=by exact_mod_cast band.1
   have b:(k:ℝ)≤953:=by exact_mod_cast band.2
   constructor <;>linarith
 have core:=every_alias (by norm_num : (1:ℝ)<(1009/954)*(1-1/20)) d hx (source n) (coset954 k) hu
 dsimp only at core
 rw[←e] at core
 rw[mode_graph954 _ _ _ band,mode_graph954 _ _ _ band,←core]
 simp only[component,ite_true,Bool.false_eq_true,ite_false,linFrequency];ring
#print axioms nonlinearity_mode954
end
end SphericalDesigns.Construction.Latitude.Kernel
