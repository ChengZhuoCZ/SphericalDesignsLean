import SphericalDesigns.Dense.Seed

/-! Decode the even cosine moments at every frequency, including zero.
Range bounds are imposed before using uniqueness of the signed expansion. -/
namespace SphericalDesigns.Dense
open Real Finset Polar
open scoped RealInnerProductSpace
noncomputable section
set_option maxHeartbeats 2300000
set_option maxRecDepth 8192
open VerifiedDot
variable {A : Chart} {E O : Data} {ps : List Plan} {d p i t : ℕ} {g : Spot}

lemma find_test {ss : List Spot} {ts : List Site}
    (h : List.Forall₂ (Test d p) ss ts) (m : g ∈ ss) : ∃ u, Test d p g u := by
  induction h with
  | nil => simp at m
  | cons h _ ih =>
    rcases List.mem_cons.mp m with rfl|m
    · exact ⟨_,h⟩
    exact ih m

lemma Ready.beams (z : Ready A E O ps) (m : g ∈ A.spots) :
    Valid (dim E) 0 g.a ∧ Valid (dim E) 0 g.b := by
  obtain ⟨u,h⟩ := find_test (of_matches z.eSamples).spots m
  exact Test.valid (data_shape z.even).width.1 h ((layout z.geo).has g m)

def axialPair (d i : ℕ) (g : Spot) : ℤ :=
  2*g.q*(g.a.f d 0 i+g.b.f d 0 i)

def axialCode (A : Chart) (E : Data) (i : ℕ) :=
  (A.spots.map (axialPair (dim E) i)).sum+(A.mid:ℤ)*2^28*field (dim E) 83 E.bank.middle i

def axialDiff (A : Chart) (E : Data) (i : ℕ) :=
  2^54*axialCode A E i-2*(A.L:ℤ)^2*cd (i+512)

lemma pair_encoded (z : Ready A E O ps) (m : g ∈ A.spots) :
    zonal g = zword 256 (dim E) (fun i => axialPair (dim E) i g) := by
  obtain ⟨u,v⟩ := z.beams m
  change 2*(g.q:ℤ)*(g.a.F 0+g.b.F 0) = _
  rw [u.packed.1,v.packed.1,zadd,zsmul]
  rfl

lemma axial_encoded (z : Ready A E O ps) :
    (A.spots.map zonal).sum + (A.mid:ℤ)*2^28*E.bank.middle =
      zword 256 (dim E) (axialCode A E) := by
  have h (xs : List Spot) (p : ∀ g ∈ xs, g ∈ A.spots) :
      (xs.map zonal).sum = zword 256 (dim E) (fun i => (xs.map (axialPair (dim E) i)).sum) := by
    induction xs with
    | nil => simp [zword]
    | cons g xs ih =>
      simp only [List.map_cons,List.sum_cons]
      rw [pair_encoded z (p _ (by simp)),ih (fun x a => p _ (by simp [a])),zadd]
  rw [h _ (fun _ a => a),(data_shape z.even).middle.eq (by decide),zsmul,zadd]
  rfl

lemma cos_encoded (h : d ≤ 512) :
    firstBits d (pull cosData 512) = zword 256 d (fun i => cd (i+512)) := by
  rw [pull_eq,first_eq h (fun i _ => (signedLane_bound ..).trans_lt (by norm_num))]
  rfl

lemma pair_size {L : ℕ} (h : Placed L g) (d i : ℕ) : |axialPair d i g| ≤ 2^124 := by
  have p : |2*(g.q:ℤ)| ≤ 4096 := by have := h.high;rw [abs_le];omega
  exact (zmul_le p (zadd_le (field_bound d 111 (g.a.F 0) i)
    (field_bound d 111 (g.b.F 0) i))).trans (by norm_num)

lemma axial_size (w : Layout A) (E : Data) (i : ℕ) : |axialCode A E i| ≤ 2^134 := by
  have s : (A.spots.length:ℤ) ≤ 271 := by exact_mod_cast w.num
  have b := w.top.trans (Nat.mul_le_mul_left 4 w.high)
  have b' : |(A.mid:ℤ)| ≤ 4096 := by rw [abs_le];omega
  have m := sum_le_length A.spots (axialPair (dim E) i) _ (fun g a => pair_size (w.has g a) _ _)
  exact (zadd_le (m.trans (mul_le_mul_of_nonneg_right s (by norm_num))) (zmul_le
    (zmul_le b' (show |(2:ℤ)^28| ≤ 2^28 by norm_num)) (field_bound _ 83 _ i))).trans
      (by norm_num)

lemma axial_safe (w : Layout A) (E : Data) (i : ℕ) : |axialDiff A E i|+2^131 < 2^256 := by
  have b : |2*(A.L:ℤ)^2| ≤ 2000000 := by
    rw [abs_of_nonneg (by positivity)]
    exact_mod_cast (Nat.mul_le_mul_left 2 (Nat.pow_le_pow_left w.high 2)).trans (by decide :
      2*999^2 ≤ 2000000)
  exact (add_le_add (zsub_le
    (zmul_le (show |(2:ℤ)^54| ≤ 2^54 by norm_num) (axial_size w E i))
    (zmul_le b (signedLane_bound 256 192 cosData (i+512)))) le_rfl).trans_lt (by norm_num)

theorem Ready.decoded (z : Ready A E O ps) (u : i < dim E) :
    |axialDiff A E i| ≤ 2^131 := by
  have c := z.bands
  unfold zonalOk at c
  dsimp only at c
  rw [axial_encoded z,cos_encoded (data_shape z.even).width.2,zsmul,zsmul,zsub] at c
  exact Code.bound (by decide : 131<256) (fun j _ => axial_safe (layout z.geo) E j) c u

end
end SphericalDesigns.Dense

