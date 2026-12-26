import SphericalDesigns.Deficit.Enclosed

namespace SphericalDesigns.Construction.Deficit
open Real BoxFFT SphereCert.Support Bridge
noncomputable section
set_option maxHeartbeats 1100000

abbrev Cells := ZBox × ZBox
def pt (k : ℤ) : ℚ := k / 512
def read (t : List Cells) (k : ℕ) := t[k]?.getD (zero,zero)
def Correct (t : List Cells) (b n : ℕ) :=
  ∀ k, k < n → symBox (pt ((b+k:ℕ):ℤ)) = read t k

lemma block {b n : ℕ} {t : List Cells}
    (h : ∀ k : Fin n, symBox (pt ((b+k.val:ℕ):ℤ)) = read t k.val) :
    Correct t b n := fun k hk => h ⟨k,hk⟩

lemma join {t u : List Cells} {b m n : ℕ} (ht : t.length = m)
    (h : Correct t b m) (g : Correct u (b+m) n) : Correct (t++u) b (m+n) := by
  intro k hk
  by_cases km : k < m
  · rw [h k km, read,read,List.getElem?_append_left (by omega)]
  rw [show b+k=b+m+(k-m) by omega, g (k-m) (by omega),read,read,
    List.getElem?_append_right (by omega),ht]

lemma r_neg (z t : ℝ) : R (-z) t = R z t := by
  rw [R,R,show 3*(-z+t) = -(3*(z-t)) by ring,show 3*(-z-t) = -(3*(z+t)) by ring,
    sinc_neg,sinc_neg,add_comm]
lemma p_neg (z t : ℝ) : P (-z) t = P z t := by
  rw [P,P,show 3*(-z+t) = -(3*(z-t)) by ring,show 3*(-z-t) = -(3*(z+t)) by ring]
  simp only [phi,sinc_neg,div_neg]
  ring

def lookup (t : List Cells) (j : ℤ) := read t j.natAbs

lemma valid_at {L n : ℕ} {i : Fin 26} (g : Counts.Grid L n i) (big : 1000 ≤ L)
    {t : List Cells} (ht : Correct t 0 538) {j : ℤ} (hj : |j| ≤ 537) :
    Covers L n (pt j) (lookup t j) := by
  have a : |(j:ℝ)| ≤ 537 := by exact_mod_cast hj
  rw [← Int.natCast_natAbs] at hj
  have u := ht j.natAbs (by omega)
  rw [zero_add] at u
  unfold lookup
  rw [←u]
  have y : |(pt (j.natAbs:ℤ):ℝ)| ≤ 21/20 := by
    unfold pt
    push_cast
    rw [abs_of_nonneg (by positivity)]
    linarith
  have h := covers g big y
  rcases le_total 0 j with p|p
  · rw [Int.natCast_natAbs,abs_of_nonneg p] at h ⊢
    exact h
  · rw [Int.natCast_natAbs,abs_of_nonpos p] at h ⊢
    have e : (pt (-j):ℝ) = -(pt j:ℝ) := by unfold pt;push_cast;ring
    unfold Covers at h
    dsimp only at h
    rw [e,mul_neg,neg_div,r_neg,p_neg] at h
    exact h

end
end SphericalDesigns.Construction.Deficit
