import SphericalDesigns.Dense.Bits
import SphericalDesigns.Dense.Rule

namespace SphericalDesigns.Dense
open Finset VerifiedDot
noncomputable section
set_option maxHeartbeats 1500000
set_option maxRecDepth 10000
set_option exponentiation.threshold 520

lemma weigh_eq (n x b : ℕ) :
    Dense.weigh n x b = VerifiedDot.weigh 256 n x b := by
  induction b with
  | zero => rfl
  | succ b h =>
    rw [Dense.weigh,VerifiedDot.weigh,h];rfl

lemma index_eq {f : Column} {n b p : ℕ} (u : p+2 ≤ 256) (v : n ≤ 2^b)
    (w : ∀ i < n, |f i| ≤ 2^p) :
    indexWord n b p (zword 256 n f) = zword 256 n (fun i => (i:ℤ)*f i) := by
  rw [indexWord]
  simp only [Dense.ones_eq,weigh_eq]
  exact zindex_eq u v w

lemma first_eq {d : ℕ} {f : Column} (h : d ≤ 512) (w : ∀ i < 512, |f i| < 2^208) :
    firstBits d (zword 256 512 f) = zword 256 d f := by
  change (((zword 256 512 f + ((Dense.ones 512 <<< 208:ℕ):ℤ)).toNat &&&
     ((1:ℕ) <<< (256*d) - 1):ℕ):ℤ) - ((Dense.ones d <<< 208:ℕ):ℤ) = _
  rw [Nat.shiftLeft_eq,Nat.shiftLeft_eq,Nat.shiftLeft_eq,Dense.ones_eq,Dense.ones_eq,
    one_mul,Nat.and_two_pow_sub_one_eq_mod,pow_mul]
  change (((offsetWord 256 512 208 (zword 256 512 f) % (2^256)^d:ℕ):ℤ) -
    (VerifiedDot.stripe 256 d (2^208):ℤ)) = _
  rw [offset_eq (by decide) w,← word_digits (by decide : 1 < (2:ℕ)^256),
    VerifiedDot.stripe_eq (by decide),zcast,zcast,zsub]
  apply zcongr
  intro i hi
  rw [digit_word (by decide : 1 < (2:ℕ)^256) (fun j hj =>
    (offset_bound w j hj).trans_le (by decide : (2:ℕ)^(208+1) ≤ 2^256)) (hi.trans_le h),
    offset_digit w i (hi.trans_le h)]
  push_cast
  ring

def cd (i : ℕ) := signedLane 256 192 cosData i
def rd (i : ℕ) := signedLane 256 192 harData i
def vert (p u i : ℕ) : ℤ :=
  ((2*(u:ℤ)+p)*(2*(i:ℤ)+p)) *
    (if p = 0 then cd (i+(512-u)) - cd (i+(512+u+p)) else
      cd (i+(512-u)) + cd (i+(512+u+p)))
def horiz (p u i : ℕ) : ℤ :=
  if p = 0 then rd (i+(512-u)) + rd (i+(512+u+p)) else
      rd (i+(512-u)) - rd (i+(512+u+p))

lemma pull_eq (x j : ℕ) :
    pull x j = zword 256 512 (fun i => signedLane 256 192 x (i+j)) := by
  change (((Dense.ones 512 * (2^193-1)) &&& (x >>> (256*j)):ℕ):ℤ) -
    ((Dense.ones 512 <<< 192:ℕ):ℤ) = _
  rw [Nat.shiftLeft_eq,Dense.ones_eq]
  exact collect_eq (by decide : 192+1 ≤ 256) 512 j x

lemma integralTable_eq (p u : ℕ) :
    integralTable p u = ⟨zword 256 512 (vert p u),zword 256 512 (horiz p u)⟩ := by
  have q (a b : ℕ) : |signedLane 256 192 cosData a|+|signedLane 256 192 cosData b| ≤ 2^196 :=
    (add_le_add (signedLane_bound 256 192 cosData a) (signedLane_bound 256 192 cosData b)).trans
      (by norm_num)
  simp only [integralTable,pull_eq]
  by_cases e : p = 0
  · simp only [beq_iff_eq,e,if_true,zsub,zadd]
    rw [index_eq (by decide : 196+2 ≤ 256) (by decide : 512 ≤ 2^9)
      (fun i _ => (abs_sub ..).trans (q (i+(512-u)) (i+(512+u+0)))), zsmul,zsmul,zadd,zsmul]
    congr 1;apply zcongr;intro i _;simp only [vert,cd,if_true];ring
  · simp only [beq_iff_eq,e,if_false,zsub,zadd]
    rw [index_eq (by decide : 196+2 ≤ 256) (by decide : 512 ≤ 2^9)
      (fun i _ => (abs_add_le ..).trans (q (i+(512-u)) (i+(512+u+p)))), zsmul,zsmul,zadd,zsmul]
    congr 1
    · apply zcongr;intro i _;simp only [vert,cd,e,if_false];ring
    · apply zcongr;intro i _;simp only [horiz,rd,e,if_false]

end
end SphericalDesigns.Dense
