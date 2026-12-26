import SphericalDesigns.VerifiedDot.Mask

/-! Signed dot products via the middle digit, correcting both offsets. -/
namespace SphericalDesigns.VerifiedDot
open Finset
set_option maxHeartbeats 700000

variable {n A B K : ℕ} {f g : ℕ → ℕ}

def packedDot (K A B n x y : ℕ) : ℤ :=
  ((((x*y) >>> (K*(n-1))) % 2^K : ℕ) : ℤ) + (n*A*B:ℕ) -
    ((x % (2^K-1))*B + A*(y % (2^K-1)) : ℕ)

def Fits (K A B n : ℕ) : Prop :=
  1 < 2^K ∧ 2*B < 2^K ∧ n*(2*A*(2*B)) < 2^K-1 ∧
  n*(2*A) < 2^K-1 ∧ n*(2*B) < 2^K-1

instance (K A B n : ℕ) : Decidable (Fits K A B n) := by unfold Fits; infer_instance

theorem packed_exact (fits : Fits K A B n)
    (hf : ∀ i < n, f i ≤ 2*A) (hg : ∀ i < n, g i ≤ 2*B) :
    packedDot K A B n (revWord (2^K) f n) (word (2^K) g n) =
      ∑ i ∈ range n, ((f i:ℤ) - A) * ((g i:ℤ) - B) := by
  obtain ⟨r,_,m,x,y⟩ := fits
  have d := middle_exact r m hf hg
  rw [digit,← Nat.pow_mul,← Nat.shiftRight_eq_div_pow] at d
  rw [packedDot,d,reverse_checksum r hf x,checksum r hg y]
  have e : ((n:ℤ)*A*B) = ∑ _ ∈ range n, (A:ℤ)*B := by
    simp [mul_assoc]
  push_cast
  rw [e,sum_mul,mul_sum,← sum_add_distrib,← sum_add_distrib,← sum_sub_distrib]
  exact sum_congr rfl fun _ _ => by ring

theorem column_exact (fits : Fits K A B n)
    (hf : ∀ i < n, f i ≤ 2*A) (active : ℕ → Bool) (data : ℕ) :
    packedDot K A B n (revWord (2^K) f n) (column K B active n data) =
      ∑ i ∈ range n, ((f i:ℤ) - A) * signed K B active data i := by
  rw [column_word fits.1 fits.2.1]
  exact packed_exact fits hf (fun i _ => entry_bound K B active data i)

end SphericalDesigns.VerifiedDot
