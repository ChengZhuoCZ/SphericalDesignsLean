import SphericalDesigns.Arc.Cutoffs

/-! Using the checked rational enclosures for actual integer masses. -/
namespace SphericalDesigns.Construction.Arc
open Real SphereCert.Support Finset SphericalDesigns.Mask.Tail
noncomputable section
set_option maxHeartbeats 1200000

variable {L n d : ℕ} {i : Fin 26}

lemma cQ_cast (d : ℕ) : (cQ d:ℝ) = c0 d := by unfold cQ c0; push_cast; rfl
lemma aQ_cast (d : ℕ) : (aQ d:ℝ) = argument d := by unfold aQ argument; push_cast; rw [cQ_cast]
lemma DQ_cast (d : ℕ) : (DQ d:ℝ) = massSlack d := by
  unfold DQ massSlack; split <;> push_cast <;> rfl

lemma series_eq (d : ℕ) : (series d:ℝ) =
    polyReal (fun k => (trigSigns k).1) 31 (argument d) := by
  unfold series polyReal
  push_cast
  simp only [aQ_cast]

lemma sinc_lower (h : d < 304) : 0 < (sQ d:ℝ) ∧ (sQ d:ℝ) ≤ floorSinc d := by
  obtain ⟨_,_,p,t,_⟩ := cutoffs ⟨d,h⟩
  refine ⟨by exact_mod_cast p,?_⟩
  obtain ⟨l,u⟩ := arg_mem h
  have z := (sinCos_dyadic_error (n:=31) (B:=10^15) l (by linarith only [u])
    (by decide) (by decide)).1
  have e := (Rat.cast_le (K:=ℝ)).mpr t
  push_cast at e z
  rw [series_eq,aQ_cast] at e
  rw [floorSinc,sinc_of_ne_zero l.ne',le_div_iff₀ l]
  linarith only [e,(abs_le.mp z).1]

lemma rounded (hd : d < 304) (l : 21 ≤ d) :
    ((limits d).lo:ℝ)-1 < massLo d ∧ massHi d < ((limits d).hi:ℝ)+1 := by
  obtain ⟨a,b⟩ := (cutoffs ⟨d,hd⟩).2.2.2.2 l
  have x := (Rat.cast_lt (K:=ℝ)).mpr a
  have y := (Rat.cast_lt (K:=ℝ)).mpr b
  push_cast at x y
  rw [cQ_cast,DQ_cast] at x y
  have p := c0_pos d
  exact ⟨x.trans_le (sub_le_sub (mul_le_mul_of_nonneg_left (sinc_lower hd).2 (by positivity))
    le_rfl),y⟩

lemma rounded_mass (g : Counts.Grid L n i) (big : 1000 ≤ L) (h : d < 304)
    (hl : 21 ≤ d) (south : Bool) :
    let M := Counts.mass L n i (site n south d)
    (limits d).lo ≤ M ∧ M ≤ (limits d).hi := by
  intro M
  obtain ⟨a,b⟩ := rounded h hl
  obtain ⟨u,v⟩ := mass_interval g big hl h south
  have l : (limits d).lo < M+1 := by
    exact_mod_cast (show ((limits d).lo:ℝ) < (M:ℝ)+1 from sub_lt_iff_lt_add.mp (a.trans_le u))
  have r : M < (limits d).hi+1 := by exact_mod_cast v.trans_lt b
  omega

lemma fixed_mass (g : Counts.Grid L n i) (big : 1000 ≤ L) (h : d < 21) (south : Bool) :
    Counts.mass L n i (site n south d) = Counts.fixed i d := by
  have hn := Low.size_n g big
  have dn : d < n := by omega
  have l : levelN n (site n south d) = d := by rw [site_level dn,levelN,min_eq_left (by omega)]
  rw [g.mass_fixed (site_lt dn south) (by omega),l]

end
end SphericalDesigns.Construction.Arc

