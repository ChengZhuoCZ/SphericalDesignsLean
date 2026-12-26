import SphericalDesigns.Orbits.LocalSum

/-! Finite proof by dihedral orbits. The case with equator reflection
uses no pole. The case without it adds exactly one north pole. -/
namespace SphericalDesigns.Orbits
open Finset Polar
noncomputable section
set_option maxHeartbeats 850000

def poles (sym : Bool) : ℕ := if sym then 0 else 1
def polarTerm (sym : Bool) (r : ℕ) : ℕ := if r = 0 then poles sym else 0

variable {n t b : ℕ} {sym : Bool} {K : Fin n → Kind} {x : Fin n → Position}

abbrev Points (b : ℕ) (sym : Bool) (K : Fin n → Kind) :=
  (Σ a : Fin n, Local b sym (K a)) ⊕ Fin (poles sym)

def cloud (b : ℕ) (sym : Bool) (K : Fin n → Kind) (x : Fin n → Position) :
    Points b sym K → Sphere2 :=
  Sum.elim (fun u => draw b sym (K u.1) (x u.1) u.2) (fun _ => pole)

def count (b : ℕ) (sym : Bool) (K : Fin n → Kind) : ℕ :=
  (∑ a, (K a).size b sym) + poles sym

lemma card_points (b : ℕ) (sym : Bool) (K : Fin n → Kind) :
    Fintype.card (Points b sym K) = count b sym K := by
  rw [Fintype.card_sum,Fintype.card_sigma,Fintype.card_fin]
  simp only [local_card,count]

lemma injective_cloud (bp : 0 < b) (good : ∀ a, Valid sym (K a) (x a))
    (sep : ∀ a c, (x a).z = (x c).z → (x a).v = (x c).v → a = c) :
    Function.Injective (cloud b sym K x) := by
  rintro (⟨a,u⟩|p) (⟨c,v⟩|r) e
  · obtain ⟨z,y⟩ := (good a).identify (good c) bp u v e
    obtain rfl := sep a c z y
    obtain rfl := (good a).distinct bp e
    rfl
  · exact ((good a).away u e).elim
  · exact ((good c).away v e.symm).elim
  · have h : poles sym ≤ 1 := by unfold poles; split <;> decide
    have : p = r := by omega
    rw [this]

def equation (t b : ℕ) (sym : Bool) (K : Fin n → Kind) (x : Fin n → Position) (r k : ℕ) : ℝ :=
  ((k:ℝ)+1) * ((∑ a, ((K a).size b sym:ℝ)*term b r k (x a)) + polarTerm sym r) -
    (if r = 0 ∧ k % 2 = 0 then ((t+1)^2:ℕ) else 0 : ℝ)

lemma equation_zero (bp : 0 < b) (r k : ℕ) (h : equation t b sym K x r k = 0) :
    (∑ a, ((K a).size b sym:ℝ)*term b r k (x a)) + polarTerm sym r =
      (((t+1)^2:ℕ):ℝ) * momentValue (2*b*r) k := by
  unfold equation at h
  have k1 : (k:ℝ)+1 ≠ 0 := by positivity
  have e : 2*b*r = 0 ↔ r = 0 := by simp [bp.ne']
  simp only [momentValue,e]
  apply mul_left_cancel₀ k1
  split_ifs at h ⊢
  · field_simp
    linarith only [h]
  · linarith only [h]

lemma no_alias (bp : 0 < b) (m k : ℕ) (e : ¬2*b ∣ m) :
    ∑ j, wave m k (cloud b sym K x j) = 0 := by
  have mp : m ≠ 0 := fun h => e (h.symm ▸ dvd_zero _)
  rw [Fintype.sum_sum_type,Fintype.sum_sigma]
  simp only [cloud,Sum.elim_inl,Sum.elim_inr,draw_other bp m k e,pole_wave,if_neg mp,sum_const_zero,
    add_zero]

lemma alias_reduction (bp : 0 < b) (good : ∀ a, Valid sym (K a) (x a)) (r k : ℕ) :
    ∑ j, wave (2*b*r) k (cloud b sym K x j) =
      if keep sym k then
        (((∑ a, ((K a).size b sym:ℝ)*term b r k (x a)) + polarTerm sym r : ℝ):ℂ) else 0 := by
  rw [Fintype.sum_sum_type,Fintype.sum_sigma]
  simp only [cloud,Sum.elim_inl,Sum.elim_inr,fun a => draw_alias (good a) bp r k,pole_wave]
  have e : 2*b*r = 0 ↔ r = 0 := by simp [bp.ne']
  simp only [e]
  by_cases h : keep sym k
  · simp only [if_pos h,polarTerm]
    split <;> simp
  · have s : sym = true := by
      cases sym
      · exact (h (.inl rfl)).elim
      · rfl
    simp [s,poles,show ¬keep true k by rwa [s] at h]

theorem from_equations (bp : 0 < b) (card : count b sym K = (t+1)^2)
    (good : ∀ a, Valid sym (K a) (x a))
    (sep : ∀ a c, (x a).z = (x c).z → (x a).v = (x c).v → a = c)
    (sol : ∀ r k : ℕ, 0 < r+k → 2*b*r+k ≤ t → keep sym k → equation t b sym K x r k = 0) :
    HasSquareDesign t := by
  apply from_waves (cloud b sym K x) ((card_points ..).trans card) (injective_cloud bp good sep)
  intro m k pos lt
  by_cases dv : 2*b ∣ m
  · obtain ⟨r,rfl⟩ := dv
    rw [alias_reduction bp good]
    split
    · next act =>
      have e := equation_zero bp r k (sol r k (by by_contra! z; simp [show r = 0 by omega,
        show k = 0 by omega] at pos) lt act)
      rw [e,Complex.ofReal_mul,Complex.ofReal_natCast]
    · next skip =>
      have ne : k%2 ≠ 0 := fun e => skip (.inr e)
      simp [momentValue,ne]
  · have ne : m ≠ 0 := fun e => dv (e.symm ▸ dvd_zero _)
    rw [no_alias bp m k dv]
    simp [momentValue,ne]

end
end SphericalDesigns.Orbits
