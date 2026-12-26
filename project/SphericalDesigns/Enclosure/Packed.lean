import SphericalDesigns.VerifiedDot.Gap
import SphericalDesigns.Enclosure.Integer
import SphericalDesigns.Orbits.Literals

/-! Check all 2399 residual inequalities by one calculation on packed
integers. A 384-bit field holds a 321-bit biased value and enough
space for all coefficient products and additions. -/
namespace SphericalDesigns.Construction.Enclosure
open SphericalDesigns.VerifiedDot
set_option maxHeartbeats 1850000
set_option maxRecDepth 8192

def raw (X i : ℕ) := lane 384 321 X i
def data (X i : ℕ) : ℤ := (raw X i:ℤ) - 2^320

def scaled (X : ℕ) := 2 * weigh 384 2399 X 12 + 3*X
def piece (X a : ℕ) := takeWords 384 2399 321 a X
def left (m X : ℕ) :=
  W m * (piece X 0 + piece X 2) + D * scaled (stripe 384 2399 (2^320)) +
    stripe 384 2399 (2^54)
def right (m X : ℕ) :=
  W m * stripe 384 2399 (2*2^320) + D * scaled (piece X 1)
def batch (m X : ℕ) := narrow 384 2399 55 (left m X) (right m X)

def good (m X : ℕ) : Prop :=
  initials m (data X 0) (data X 1) ∧ data X 2400 = 0 ∧ batch m X = true
instance (m X : ℕ) : Decidable (good m X) := by unfold good;infer_instance

variable {m X : ℕ}

lemma scaled_eq {f : ℕ → ℕ} (u : ∀ i < 2399, f i < 2^384) :
    scaled (word (2^384) f 2399) = word (2^384) (fun i => (2*i+3)*f i) 2399 := by
  unfold scaled
  rw [weigh_word (by decide) u (by decide : 2399 ≤ 2^12),word_scalar,word_scalar,word_add]
  apply word_congr
  intro i _
  ring

def leDigit (m X i : ℕ) :=
  W m * (raw X i + raw X (i+2)) + D*((2*i+3)*2^320) + 2^54

def riDigit (m X i : ℕ) :=
  W m * (2*2^320) + D*((2*i+3)*raw X (i+1))

lemma le_eq (m X : ℕ) : left m X = word (2^384) (leDigit m X) 2399 := by
  have u : ∀ _ : ℕ, (2:ℕ)^320 < 2^384 := fun _ => by decide +kernel
  unfold left piece
  simp only [stripe_eq (by decide : 0 < 384),takeWords_eq (by decide : 0 < 384) _
    (by decide : 321 ≤ 384),add_zero]
  rw [scaled_eq (fun i _ => u i),word_add,word_scalar,word_scalar,word_add,word_add]
  rfl

lemma ri_eq (m X : ℕ) : right m X = word (2^384) (riDigit m X) 2399 := by
  unfold right piece
  rw [stripe_eq (by decide : 0 < 384),takeWords_eq (by decide : 0 < 384) _
    (by decide : 321 ≤ 384),scaled_eq (by
      intro i _
      exact (lane_lt ..).trans (by decide +kernel)),word_scalar,word_scalar,word_add]
  rfl

lemma word_limits (mu : m ≤ 1830*10^6) {i : ℕ} (h : i < 2399) (X : ℕ) :
    leDigit m X i < 2^384 ∧ riDigit m X i + 2^55 ≤ 2^384 := by
  have w : W m ≤ 2^41 := by unfold W;omega
  have t : D ≤ 2^30 := by decide
  have y : 2*i+3 ≤ 2^13 := by omega
  have l (k : ℕ) : raw X k ≤ 2^321 := (lane_lt ..).le
  have a := Nat.mul_le_mul w (Nat.add_le_add (l i) (l (i+2)))
  have b := Nat.mul_le_mul t (Nat.mul_le_mul_right (2^320) y)
  have c := Nat.mul_le_mul_right (2*2^320) w
  have d := Nat.mul_le_mul t (Nat.mul_le_mul y (l (i+1)))
  unfold leDigit riDigit
  omega

lemma packed_tests (mu : m ≤ 1830*10^6) (v : batch m X = true)
    (k : ℕ) (u : k+2 ≤ 2400) :
    test m k (data X k) (data X (k+1)) (data X (k+2)) := by
  rw [batch,le_eq,ri_eq] at v
  obtain ⟨a,b⟩ := narrow_spec (by decide) (by decide)
    (fun i h => (word_limits mu h X).1) (fun i h => (word_limits mu h X).2)
    v (by omega : k < 2399)
  have e : (W m:ℤ)*(data X k+data X (k+2)) - (D:ℤ)*(2*(k:ℤ)+3)*data X (k+1) =
      (leDigit m X k:ℤ) - (riDigit m X k:ℤ) - 2^54 := by
    unfold data leDigit riDigit
    push_cast;ring
  rw [test,e,abs_le]
  omega

theorem good_checked (g : good m X) : Checked m (data X) :=
  ⟨g.1,g.2.1,packed_tests g.1.2.1 g.2.2⟩

theorem good_correct (g : good m X) {k : ℕ} (u : k ≤ 2400) :
    |value (data X) k-Bessel.J k (arg m)| ≤ 1/10^80 := (good_checked g).correct u

end SphericalDesigns.Construction.Enclosure

