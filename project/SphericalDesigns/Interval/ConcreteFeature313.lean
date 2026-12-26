import SphericalDesigns.Interval.ConcreteSeed313

namespace SphereCert.Support.Seed313
set_option maxRecDepth 60000
set_option maxHeartbeats 0

noncomputable def radOne (x:ℝ) : ℝ := Real.sqrt 3/2 * Real.sin x
noncomputable def rowWeight : ℝ := Real.sqrt (13*(3/5:ℝ)) / 314
noncomputable def fact : ℝ := Real.sqrt ((117:ℝ)/(5*628^2))
def rf : ℕ := 11257646082537027609441253563199265098177893883
def rb : ZBox := ⟨rf,rf+1⟩

theorem rowWeight_identity : rowWeight*(Real.sqrt 3/2)=fact := by
  have he : (rowWeight*(Real.sqrt 3/2))^2=fact^2 := by
    unfold rowWeight fact
    rw[mul_pow,div_pow,div_pow,Real.sq_sqrt (by norm_num),Real.sq_sqrt (by norm_num),Real.sq_sqrt (by norm_num)]
    norm_num
  have a : 0≤rowWeight*(Real.sqrt 3/2) := by unfold rowWeight;positivity
  have b : 0≤fact := Real.sqrt_nonneg _
  exact le_antisymm ((sq_le_sq₀ a b).mp he.le) ((sq_le_sq₀ b a).mp he.ge)

theorem factorHolds : rb.Holds (B:ℤ) fact := by
  have q : (0:ℕ)<5*628^2 := by decide
  have h1 : rf^2*(5*628^2)≤B^2*117 := by decide
  have h2 : B^2*117≤(rf+1)^2*(5*628^2) := by decide
  have hr:=sqrtRange q h1 h2
  simpa only [ZBox.Holds,rb,fact,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,Int.cast_natCast,Int.cast_add,Int.cast_one,Nat.cast_add,Nat.cast_one] using hr

/-- Appendix C m=l=1, first (single thirteen-point) ring, first meridional and east
rows: the actual derivative and angular feature are certified from ring integers
rather than assuming that their input arrays have the right meaning. -/
theorem firstTwoWeightedFeatures :
    |rowWeight*(deriv radOne theta) - (8468440410:ℝ)/S| < 1/(S:ℝ) ∧
    |rowWeight*(radOne theta / Real.sin theta) - (8469311599:ℝ)/S| < 1/(S:ℝ) := by
  have hA:0<A:=by decide
  have hD:0<D:=by decide
  have hBD:50*A<157*D:=by decide
  have hb:0<B:=by decide
  have hs:0<S:=by decide
  have hp:0<(B:ℤ):=by exact_mod_cast hb
  have ha:ang.Holds (B:ℤ) theta:=by norm_num[ang,B,D,A,theta,ZBox.Holds]
  have ht:= dyadic_angles hA hD hBD
  have hc:4^(61+1)*B≤(61+1).factorial:=by decide
  have hsine : Real.sin theta ≠0 := (Real.sin_pos_of_pos_of_lt_pi ht.1 ht.2.2).ne'
  have hcs:cs.Holds (B:ℤ) (Real.cos theta):=(verifiedTrig hb ha ht.1 ht.2.1.le hc).2
  have hdr : deriv radOne theta=Real.sqrt 3/2*Real.cos theta :=
    ((Real.hasDerivAt_sin theta).const_mul (Real.sqrt 3/2)).deriv
  have hrad : radOne theta/Real.sin theta=Real.sqrt 3/2 := by
    unfold radOne;field_simp[hsine]
  rw[hdr,hrad,←mul_assoc,rowWeight_identity]
  have mer:inside 8468440410 (mulOut (B:ℤ) rb cs) := by decide
  have east:inside 8469311599 rb := by decide
  exact ⟨center_exact hp hs (mulOut_sound hp factorHolds hcs) mer.1 mer.2,
     center_exact hp hs factorHolds east.1 east.2⟩

#print axioms firstTwoWeightedFeatures
end SphereCert.Support.Seed313
