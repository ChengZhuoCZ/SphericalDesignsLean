import SphericalDesigns.VerifiedDot.ZWord

/-! Multiplication of every signed field by its own index. The offset
can be reapplied to a linear combination as long as its individual
entries are bounded. -/
namespace SphericalDesigns.VerifiedDot
open Finset
set_option maxHeartbeats 900000

def zindex (K n b p : ℕ) (z : ℤ) :=
  let c := stripe K n (2^p)
  (weigh K n (z+(c:ℤ)).toNat b:ℤ) - (weigh K n c b:ℤ)

variable {K n b p : ℕ} {f : ℕ → ℤ}

theorem zindex_eq (k : p+2 ≤ K) (size : n ≤ 2^b)
    (hf : ∀ i < n, |f i| ≤ 2^p) :
    zindex K n b p (zword K n f) = zword K n (fun i => (i:ℤ)*f i) := by
  let g := fun i => (f i+2^p).toNat
  have h (i) (u : i < n) : (g i:ℤ) = f i+2^p := by
    dsimp only [g]
    exact Int.toNat_of_nonneg (by have := (abs_le.mp (hf i u)).1;omega)
  have t : 2^p+2^p < (2:ℕ)^K := by
    have a := Nat.pow_le_pow_right (by decide : 0 < 2) k
    rw [pow_add] at a
    have : 0 < 2^p := by positivity
    omega
  have q (i) (u : i < n) : g i < 2^K := by
    have w := h i u
    have r := (abs_le.mp (hf i u)).2
    have l : (2:ℤ)^p = ((2^p:ℕ):ℤ) := by simp
    omega
  have e : (zword K n f + (stripe K n (2^p):ℤ)).toNat = word (2^K) g n := by
    apply_fun (Nat.cast (R:=ℤ)) using Nat.cast_injective
    rw [stripe_eq (by omega),zcast,zcast,zadd]
    have a : zword K n (fun i => f i + ((2^p:ℕ):ℤ)) = zword K n (fun i => (g i:ℤ)) :=
      zcongr (fun i l => by simpa using (h i l).symm)
    rw [a,←zcast,Int.toNat_natCast]
  unfold zindex
  dsimp only
  rw [e,stripe_eq (by omega),weigh_word (by omega) q size,
    weigh_word (K:=K) (f:=fun _ => 2^p) (by omega) (fun _ _ => (Nat.le_add_right _ _).trans_lt t) size,zcast,zcast,zsub]
  apply zcongr
  intro i l
  push_cast
  rw [h i l]
  ring

end SphericalDesigns.VerifiedDot
