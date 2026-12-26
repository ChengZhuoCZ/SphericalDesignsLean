import SphericalDesigns

/-! Inspect the exact types and their transitive axiom dependencies. -/
open SphericalDesigns

#check squareDesign_through_125
#check Dense.allFinite
#check squareDesign_middle
#check squareDesign_from_999
#check manuscriptClaim
#check paperDesign
#check equal_weight_spherical_designs
#check spherical_designs_normalized

#print Ambient
#print Sphere2
#print area
#print normalizedArea
#print restrictPoly
#print degreeRestrictions
#print ExactTo
#print HasSquareDesign
#print ManuscriptClaim
#print PaperDesign
#print Dense.Span
#print Dense.allFinite
#print squareDesign_middle
#print squareDesign_from_999
#print manuscriptClaim
#print paperDesign
#print equal_weight_spherical_designs
#print spherical_designs_normalized

/- The statement on page 1 of the overview. Only standard Mathlib
objects occur in the type. The set is chosen before the function. -/
open MeasureTheory in
example (t : ℤ) (ht : 1 ≤ t) :
    ∃ s : Finset ↥(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1),
      (s.card : ℤ) = (t + 1)^2 ∧
        ∀ f : Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 → ℝ,
          (∃ p : MvPolynomial (Fin 3) ℝ,
            (p.totalDegree : ℤ) ≤ t ∧
              f = fun x => MvPolynomial.eval (fun i => x.val i) p) →
          (1 / (s.card : ℝ)) * (∑ x ∈ s, f x) =
            (1 / (4 * Real.pi)) *
              ∫ x, f x ∂((volume : Measure (EuclideanSpace ℝ (Fin 3))).toSphere) := by
  obtain ⟨s, hc, he⟩ := paperDesign t ht
  have card : (s.card : ℤ) = (t+1)^2 := by
    rw [hc]
    push_cast
    rw [Int.toNat_of_nonneg (by omega)]
  refine ⟨s, card, ?_⟩
  rintro _ ⟨p, hp, rfl⟩
  exact he p (by omega)

/- Both sets of rows refer to the same chart, including the order zero
singleton. Covered quantifies over all entries of the chosen matrix. -/
#print Dense.Completed
#print Dense.Ready
#print Dense.Passed
#print Dense.totalRows
#print Dense.Covered
open SphericalDesigns.Dense in
example (L : ℕ) (lo : 127 ≤ L) (hi : L ≤ 999) :
    ∃ A E O ps, A.L = L ∧ Ready A E O ps ∧
      dim E = (L+1)/2 ∧ dim O = L/2 ∧ dim E + dim O = L ∧
      ∀ m < L, Covered (if m%2 = 0 then E else O) m True := by
  obtain ⟨A, E, O, ps, hL, r⟩ := allFinite L lo (by omega)
  have e := of_matches r.eSamples
  have o := of_matches r.oSamples
  have de : dim E = (L+1)/2 := by rw [dim, e.parity, e.lens, hL, Nat.sub_zero]
  have od : dim O = L/2 := by rw [dim, o.parity, o.lens, hL, Nat.add_sub_cancel]
  refine ⟨A, E, O, ps, hL, r, de, od, by omega, ?_⟩
  intro m hm
  split
  · exact r.e.covered (data_shape r.even) (by rw [e.lens, hL]; exact hm)
      (by rw [e.parity]; assumption) (fun _ => r.first)
  · obtain ⟨_, p⟩ := r.o
    exact p.covered (data_shape r.odd) (by rw [o.lens, hL]; exact hm)
      (by rw [o.parity]; omega) (fun h => by rw [o.parity] at h; contradiction)

set_option maxRecDepth 16384 in
example : (Finset.Icc 127 999 : Finset ℕ).card = 873 ∧
    (∑ L ∈ Finset.Icc 127 999, L : ℕ) = 491499 := by decide +kernel

/- Reassemble the overview's five ranges using the independent
constructions, including the common endpoint 999. -/
example : ManuscriptClaim := by
  refine assemble_ranges (P := HasSquareDesign) ?_ ?_ ?_ ?_ ?_
  · exact fun t a b => squareDesign_through_125 t a (by omega)
  · intro t lo hi
    by_cases h : t ≤ 125
    · exact squareDesign_through_125 t (by omega) h
    exact squareDesign_middle t (by omega) (by omega)
  · exact fun t lo hi => squareDesign_middle t (by omega) (by omega)
  · intro t lo hi
    by_cases h : t ≤ 998
    · exact squareDesign_middle t (by omega) h
    exact squareDesign_from_999 t (by omega)
  · exact fun L h => squareDesign_from_999 _ (by omega)

#print axioms brouwer_fixed_point
#print axioms points_as_integer
#print axioms points_as_real
#print axioms restriction_integrable
#print axioms hasSquareDesign_iff_restrictions
#print axioms surfaceArea_total
#print axioms integral_normalizedArea
#print axioms surface_measure_formula
#print axioms normalized_measure_formula
#print axioms hasSquareDesign_iff_paper
#print axioms manuscriptClaim_iff_paper
#print axioms squareDesign_through_125
#print axioms Dense.allFinite
#print axioms squareDesign_middle
#print axioms squareDesign_from_999
#print axioms manuscriptClaim
#print axioms paperDesign
#print axioms equal_weight_spherical_designs
#print axioms spherical_designs_normalized
