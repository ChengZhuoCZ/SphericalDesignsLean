import SphericalDesigns.Moments.Words

/-! Bounds used for correctness of the signed integer row tests.
No estimate on the accuracy of stored entries is needed here. -/
namespace SphericalDesigns.Construction.Moments
open SphericalDesigns.VerifiedDot Enclosure
set_option maxHeartbeats 1600000
set_option exponentiation.threshold 1800

variable {i k X : ℕ} {t x y u v : ℤ}

lemma times (p : |x| ≤ u) (q : |y| ≤ v) : |x*y| ≤ u*v := by
  rw [abs_mul]
  exact mul_le_mul p q (abs_nonneg _) ((abs_nonneg _).trans p)

lemma addb (p : |x| ≤ u) (q : |y| ≤ v) : |x+y| ≤ u+v :=
  (abs_add_le ..).trans (add_le_add p q)
lemma subb (p : |x| ≤ u) (q : |y| ≤ v) : |x-y| ≤ u+v :=
  (abs_sub ..).trans (add_le_add p q)

lemma zindex_bound (h : i ≤ 2162) : |(i:ℤ)| ≤ 2162 := by
  rw [abs_of_nonneg (by omega)];omega

lemma ze_bound (h : i ≤ 2162) : |ze i| ≤ 5000000 :=
  (times (zindex_bound h) (addb (zindex_bound h) (by norm_num : |(1:ℤ)| ≤ 1))).trans
    (by norm_num)

lemma zd_bound (u : |t| ≤ 2000000) (h : i ≤ 2162) (X : ℕ) : |zd t (data X) i| ≤ 2^343 :=
  (subb (times (times (by norm_num : |(1000:ℤ)| ≤ 1000) (zindex_bound h))
    (data_bound X i)) (times u (data_bound X (i+1)))).trans (by norm_num)

lemma zw_bound (u : |t| ≤ 2000000) (h : i ≤ 2162) (l : k ≤ 2162) (X : ℕ) :
    |zw t (data X) i k| ≤ 2^698 :=
  (times (times (by norm_num : |(2000:ℤ)| ≤ 2000) u)
    (subb (times (zd_bound u h X) (data_bound X k))
      (times (data_bound X i) (zd_bound u l X)))).trans (by norm_num)

lemma zlast_bound (u : |t| ≤ 2000000) (h : i ≤ 2162) (l : k ≤ 2162) (X : ℕ) :
    |zlast t (data X) i k| ≤ 2^709 := by
  unfold zlast
  rw [sq]
  apply (times (times (by norm_num : |(2:ℤ)| ≤ 2) (times u u))
    (addb (addb (times (times (by norm_num : |(1000:ℤ)| ≤ 1000) (data_bound X i)) (data_bound X k))
      (times (zd_bound u h X) (data_bound X k)))
      (times (data_bound X i) (zd_bound u l X)))).trans
  norm_num

lemma odd_bound (h : i ≤ 2162) : |2*(i:ℤ)+3| ≤ 4400 ∧ |2*(i:ℤ)+5| ≤ 4400 := by
  rw [abs_le,abs_le]
  omega

lemma zstep_bound (u : |t| ≤ 2000000) (h : i ≤ 2160) (l : k ≤ 2160) (X : ℕ)
    (p : |x| ≤ 2^720) (q : |y| ≤ 2^720) :
    |zstep t (data X) i k x y| + 2^40 < 2^768 := by
  have a : i ≤ 2162 := by omega
  have b : k+1 ≤ 2162 := by omega
  have r := subb (times (subb (ze_bound a) (ze_bound b)) (addb q p))
    (times (odd_bound (i:=k) (by omega)).1 (zw_bound u a b X))
  exact (add_le_add r le_rfl).trans_lt (by norm_num)

lemma sum_limit₁ (h : i ≤ 2162) (p : |x| ≤ 2^720) (q : |y| ≤ 2^720)
    {z : ℤ} (r : |z| ≤ 2^720) : |x+y-(2*(i:ℤ)+3)*z| < 2^768 :=
  (subb (addb p q) (times (odd_bound h).1 r)).trans_lt (by norm_num)

lemma sum_limit₂ (h : i ≤ 2162) (p : |x| ≤ 2^720) (q : |y| ≤ 2^720)
    {z : ℤ} (r : |z| ≤ 2^720) : |x+y-(2*(i:ℤ)+5)*z| < 2^768 :=
  (subb (addb p q) (times (odd_bound h).2 r)).trans_lt (by norm_num)

end SphericalDesigns.Construction.Moments
