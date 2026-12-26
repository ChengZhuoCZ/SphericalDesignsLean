import SphericalDesigns.Dense.Factor
import SphericalDesigns.Dense.Schema

/-! Signed fields and certificates of simultaneous upper and lower bounds.
The guard on the absolute values is essential in the converse. -/
namespace SphericalDesigns.Dense
open Finset VerifiedDot
noncomputable section
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192
variable {d b i u : ℕ} {f : Column} {z : ℤ}

def field (d b : ℕ) (z : ℤ) := signedLane 256 b (offsetWord 256 d b z)
def Code (d b : ℕ) (z : ℤ) : Prop := limit d b z = true

lemma field_bound (d b : ℕ) (z : ℤ) (i : ℕ) :
    |field d b z i| ≤ 2^b := signedLane_bound ..

lemma Code.eq (h : Code d b z) (w : b < 256) :
    z = zword 256 d (field d b z) := by
  have g : ((Dense.ones d <<< b : ℕ):ℤ) = (VerifiedDot.stripe 256 d (2^b):ℤ) := by
    rw [Nat.shiftLeft_eq,ones_eq];rfl
  let x := offsetWord 256 d b z
  change (Nat.beq ((z+((Dense.ones d <<< b:ℕ):ℤ)).toNat &&&
    (Dense.ones d * ((2:ℕ) <<< b - 1))) (z+((Dense.ones d <<< b:ℕ):ℤ)).toNat &&
    decide (0 ≤ z+((Dense.ones d <<< b:ℕ):ℤ))) = true at h
  rw [Bool.and_eq_true, Nat.beq_eq,decide_eq_true_eq,g,Nat.shiftLeft_eq,←pow_succ',ones_eq] at h
  have v := collect_eq (K:=256) (b:=b) (by omega) d 0 x
  rw [collect] at v
  have a : takeWords 256 d (b+1) 0 x = x := by
    simpa [takeWords,VerifiedDot.stripe,x,offsetWord,Nat.and_comm] using h.1
  rw [a] at v
  simp only [add_zero] at v
  have e : (x:ℤ) = z+VerifiedDot.stripe 256 d (2^b) := Int.toNat_of_nonneg h.2
  exact (by rw [e,add_sub_cancel_right] at v;exact v)

theorem Code.bound (w : b < 256) (l : ∀ j < d, |f j| + 2^b < 2^256)
    (v : Code d b (zword 256 d f)) (m : i < d) : |f i| ≤ 2^b := by
  have a := sub_eq_zero.mpr (v.eq w)
  rw [zsub] at a
  have e := zzero (fun j h => (abs_sub ..).trans_lt
    ((add_le_add le_rfl (field_bound d b _ j)).trans_lt (l j h))) a m
  rw [sub_eq_zero.mp e]
  exact field_bound ..

lemma times (n : ℕ) (f : Column) (a : ℤ) :
    zword 256 n f * a = zword 256 n (fun i => f i * a) := by
  rw [mul_comm,zsmul]
  exact zcongr fun i _ => mul_comm ..

lemma single_digit (v : u < d) (b : ℕ) :
    (ident u b:ℤ) = zword 256 d (fun i => if i=u then 2^b else 0) := by
  change (((1:ℕ) <<< (256*u+b):ℕ):ℤ) = _
  rw [Nat.shiftLeft_eq,one_mul,pow_add,pow_mul,zword,sum_eq_single_of_mem u (mem_range.mpr v)]
  · push_cast;rw [if_pos rfl,mul_comm]
  · intro j _ m
    rw [if_neg m,zero_mul]

lemma tagged_eq (x k : ℕ) : bits (k+64) (tagged x) = bits k x := by
  have r : ((x >>> 256) &&& (2^64-1)) < (2:ℕ)^64 := by
    rw [Nat.and_two_pow_sub_one_eq_mod]
    exact Nat.mod_lt _ (by positivity)
  change ((x <<< 64) + ((x >>> 256) &&& (2^64-1))) >>> (k+64) &&& mask = (x >>> k &&& mask)
  rw [Nat.shiftLeft_eq,add_comm k,Nat.shiftRight_add,Nat.shiftRight_eq_div_pow _ 64,
    mul_comm x,Nat.mul_add_div (by positivity),Nat.div_eq_of_lt r,add_zero]

end
end SphericalDesigns.Dense
