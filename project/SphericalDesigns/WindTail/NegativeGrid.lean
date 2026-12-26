import SphericalDesigns.WindTail.HalfSamples
import SphericalDesigns.WindTail.LongitudeCaps
namespace SphericalDesigns.Mask.Tail
open Real Finset Set MeasureTheory Coefficients SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1200000
lemma real_im_energy (r k L:ℕ)(w:Fin (k+1)→ℂ)(z:ℝ):
 modePoint (m:=r+1) L (z/L) w = fieldPair r k L (fun i=>(w i).re) false z+
    fieldPair r k L (fun i=>(w i).im) false z:=by
 simp only[modePoint,Complex.normSq_apply,(weighted_parts _ _).1,(weighted_parts _ _).2,fieldPair,
 Bool.false_eq_true,ite_false,scaledField,Nsum,Esum]
 ring
/-- The bound on either entire actual exterior grid uses common 1.01
cell weights and the exact true coefficient energy. The subset of exterior
sites can be arbitrary and need not be contiguous or symmetric. -/
theorem negative_grid30 {r k L:ℕ}(top:r+2+k<L)(mass:310≤r+2)(w:Fin (k+1)→ℂ)
 {c h:ℝ}(hl:592/100≤h)(hu:h≤6)(s:Finset ℕ)(y:ℕ→ℝ)
 (neg:∀j∈s,π*L≤(j:ℝ)*h+c ∧ (j:ℝ)*h+c≤2*π*L)
 (away:∀j∈s,((r:ℝ)+2)/(144/125)≤|wScale L ((j:ℝ)*h+c)|)
 (disp:∀j∈s,|y j-((j:ℝ)*h+c)|≤9/10):
 h*(∑j∈s,|wScale L (y j)| *modePoint (m:=r+1) L (y j/L) w)≤30*nativeEnergy (r+1) k w:=by
 have lp:0<(L:ℝ):=by exact_mod_cast (by omega:0<L)
 have mp:310≤((r:ℝ)+2):=by exact_mod_cast mass
 have sep:=displacement_separation s y (by linarith only[hl]) disp
 have inner:=fun j hj=>cell_inside lp mp (neg j hj).1 (neg j hj).2 (away j hj) (disp j hj)
 have rat(j)(hj:j∈s)(z:ℝ)(hz:z∈Icc (y j-1/2) (y j+1/2)):
   |wScale L (y j)|≤101/100*|wScale L z|:=by
    apply weight_ratio_unit lp mp (away j hj) (by rw[abs_sub_comm];exact disp j hj)
    exact abs_le.mpr ⟨by linarith only[hz.2],by linarith only[hz.1]⟩
 have nr:=negative_sample_energy top (fun i=>(w i).re) s y sep inner rat
 have ni:=negative_sample_energy top (fun i=>(w i).im) s y sep inner rat
 have d:=mixed_orthogonality (r+1) k w
 change nativeEnergy (r+1) k w = _ at d
 simp only[Complex.normSq_apply,←sq,sum_add_distrib,mul_add] at d
 simp_rw[real_im_energy,mul_add,sum_add_distrib]
 have B:=add_le_add nr ni
 have C: (∑j∈s,|wScale L (y j)| *fieldPair r k L (fun i=>(w i).re) false (y j))+
      (∑j∈s,|wScale L (y j)| *fieldPair r k L (fun i=>(w i).im) false (y j))≤404/100*nativeEnergy (r+1) k w:=by linarith only[B,d]
 exact (mul_le_mul_of_nonneg_left C (by linarith:0≤h)).trans (by
   have H:=mul_le_mul_of_nonneg_right hu (show 0≤404/100*nativeEnergy (r+1) k w by exact mul_nonneg (by norm_num) (enPos (r+1) k w))
   linarith only[H,enPos (r+1) k w])
#print axioms negative_grid30
end
end SphericalDesigns.Mask.Tail
