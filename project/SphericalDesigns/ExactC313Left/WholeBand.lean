import SphericalDesigns.ExactC313Left.TrueEndpoint
open scoped BigOperators
namespace SphericalDesigns.ExactC313Left
noncomputable section
open SphereCert.Support.Seed313.Endpoint.LastBlock

def isEast (k:Fin 652):Bool:=(F313.tag k).east
def northEnergy (x:Fin 21→ℝ):ℝ:=∑ k:Fin 652,
   if isEast k then 0 else trueSign k*(∑ i, ExactC313.trueBlock k i*x i)^2
def eastEnergy (x:Fin 21→ℝ):ℝ:=∑ k:Fin 652,
   if isEast k then trueSign k*(∑ i, ExactC313.trueBlock k i*x i)^2 else 0

lemma sum_split (s:ℝ) (x:Fin 21→ℝ):
   (∑ k:Fin 652, trueSign k*(∑ i, trueBlock s k i*x i)^2)=
     (313/s)^2*northEnergy x+eastEnergy x:=by
  unfold northEnergy eastEnergy
  rw[Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl;intro k hk
  have h (i:Fin 21):trueBlock s k i*x i=rowScale s k*(ExactC313.trueBlock k i*x i):=by unfold trueBlock;ring
  simp_rw[h,←Finset.mul_sum]
  cases a:(F313.tag k).east <;> simp [rowScale,isEast,a,mul_pow] <;> ring

lemma true_right_lower (x:Fin 21→ℝ) (hx:(∑ i,(x i)^2)=1):
    3/500 < ∑ k:Fin 652, trueSign k*(∑ i, trueBlock 313 k i*x i)^2:=by
  simpa [trueBlock,right_scale,trueSign] using ExactC313.true_endpoint_lower x hx

/-- Strict normalized larger-basis signed Gram gap **simultaneously** throughout
the full [293,313] band at t=313. The north and east energies are individually
signed and neither is assumed nonnegative. This is before restriction to the
native order basis; it is not a claim that degree 313 is already a design. -/
theorem grouped_larger_basis {s:ℝ} (lo:293≤s) (hi:s≤313) (x:Fin 21→ℝ) (hx:(∑i,(x i)^2)=1):
    3/500 < ∑ k:Fin 652, trueSign k*(∑ i, trueBlock s k i*x i)^2:=by
  have a:=true_left_lower x hx
  have b:=true_right_lower x hx
  rw[sum_split] at a b ⊢
  have p:0<s:=by linarith
  have lower:(313:ℝ)/313≤313/s:=div_le_div_of_nonneg_left (by norm_num) p hi
  have upper:(313:ℝ)/s≤313/293:=div_le_div_of_nonneg_left (by norm_num) (by norm_num) lo
  by_cases h:0≤northEnergy x
  · exact b.trans_le (add_le_add_right (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by norm_num) lower 2) h) _)
  · exact a.trans_le (add_le_add_right (mul_le_mul_of_nonpos_right (pow_le_pow_left₀ (by positivity) upper 2) (le_of_not_ge h)) _)
end
end SphericalDesigns.ExactC313Left
