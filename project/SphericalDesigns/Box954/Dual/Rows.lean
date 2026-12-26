import SphericalDesigns.Box954.Dual.Linear
import SphericalDesigns.Box954.Dual.RowType
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
open Finset Real Kernel.Characteristic.Direct954 Joint954 SourceSolve Full EndpointMatrix
noncomputable section
set_option maxHeartbeats 1000000
set_option maxRecDepth 60000
/-- Sharp row weights, linear adjoint, and all 15 coupled nonlinear filters are
asserted simultaneously about exactly one array of integer weights. -/
theorem verified_row (r:ℕ)(a:RawRow)(good:Numeric r a):
 let W:=witness a.x a.y a.n a.s
 ‖rowCL (wr W)‖≤(wnum[r]!:ℝ)/10^12 ∧
 ‖rowCL (sr (decide (r<58)) (r%58) muls[r]!)-(rowCL (wr W)).comp (reference 4)‖≤7/10^11 ∧
 ∀k:Fin 15,∀j:ℕ,termQ (classIx (decide (r<58))) (r%58) muls[r]! a.z j k.val=
   (2^20*extterm (decide (r<58)) k (((r%58:ℕ):ℤ)-(j:ℤ))-muls[r]!*extterm false k (-(j:ℤ)))*10^12+
    2^20*∑i∈range 250,W.w i*extterm (sel i) k (-1-(i%125:ℕ)-(j:ℤ)):=by
 rcases good with ⟨ch,res,⟨mass,pos⟩,codes⟩
 dsimp only
 refine ⟨?_,true_operator_row actual_dictionary ch res,fun k j=>joint_row_table _ _ k _ _ a.z j (checks_sound (ch _)) (codes k).1 (codes k).2⟩
 apply (rowCL_bound _).trans
 unfold wr
 simp only [abs_div,abs_of_pos (by norm_num : 0<(10:ℝ)^12),←sum_div]
 apply div_le_div_of_nonneg_right _ (by positivity)
 rw[finite_sum] at mass
 simp only [fast_w]
 have h:(∑i:I250,((ww a.x a.y i.val).natAbs:ℝ))=(((wnum[r]!).toNat:ℕ):ℝ):=by exact_mod_cast mass
 have hx:(((wnum[r]!).toNat:ℕ):ℝ)=(wnum[r]!:ℝ):=by
  exact_mod_cast Int.toNat_of_nonneg pos
 rw[hx] at h
 simpa only[Int.cast_natAbs,Int.cast_abs] using h.le
#print axioms verified_row
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
