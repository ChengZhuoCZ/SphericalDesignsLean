import SphericalDesigns.Gram.Bank

/-! A certificate of the last nonzero entry of a rounded sampling
column. The underlying real Bessel functions need not vanish there. -/
namespace SphericalDesigns.Construction.Gram
open SphericalDesigns.VerifiedDot
set_option maxHeartbeats 1300000
set_option maxRecDepth 24000

def Supports (V : Bank) (C : ℕ → ℕ) : Prop :=
  ∀ d < 304, ∀ e, ∀ p < 17, ∀ i ≤ 2160, C d ≤ i → stored (V d e p) i = 0

def tailTest (X c : ℕ) := collect 384 (2161-c) 180 c X = 0
instance (X c : ℕ) : Decidable (tailTest X c) := by unfold tailTest;infer_instance

lemma tailTest_spec {X c i : ℕ} (h : tailTest X c) (l : c ≤ i) (hi : i ≤ 2160) :
    stored X i = 0 := by
  rw [tailTest,collect_eq (by decide)] at h
  have w : ∀ j < 2161-c, |signedLane 384 180 X (j+c)| < 2^384 :=
    fun j _ => (signedLane_bound ..).trans_lt (by decide +kernel)
  have a := zzero w h (by omega : i-c < 2161-c)
  rwa [Nat.sub_add_cancel l] at a

def supportAt (F : Bool → ℕ → ℕ) (c : ℕ) :=
  ∀ e : Bool, ∀ p : Fin 17, tailTest (F e p.val) c
instance (F : Bool → ℕ → ℕ) (c : ℕ) : Decidable (supportAt F c) := by unfold supportAt;infer_instance

lemma supports_of_test {V : Bank} {C : ℕ → ℕ}
    (t : ∀ d : Fin 304, supportAt (V d.val) (C d.val)) : Supports V C := by
  intro d h e p hp i hi l
  exact tailTest_spec (t ⟨d,h⟩ e ⟨p,hp⟩) l hi

end SphericalDesigns.Construction.Gram
