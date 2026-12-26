import SphericalDesigns.Enclosure.Packed

/-! Integer derivative recurrence for all index lanes at once.
The predecessor of index zero has a coefficient of zero. -/
namespace SphericalDesigns.Construction.Enclosure
open SphericalDesigns.VerifiedDot
set_option maxHeartbeats 1800000
set_option maxRecDepth 8192

def earlier (X : ℕ) := X * 2^384
def loRaw (X i : ℕ) := raw (earlier X) i

lemma prev (X i : ℕ) : i*loRaw X i = i*raw X (i-1) := by
  cases i with
  | zero => simp
  | succ i =>
    have p : 0 < (2:ℕ)^384 := by decide +kernel
    simp only [loRaw,earlier,raw,lane,digit,Nat.succ_sub_one]
    rw [pow_succ ((2:ℕ)^384) i,Nat.mul_div_mul_right _ _ p]

def idx (n X : ℕ) := weigh 384 n X 12
def jets (n X : ℕ) := takeWords 384 n 321 0 X
def later (n X : ℕ) := takeWords 384 n 321 1 X
def jl (n X Y : ℕ) :=
  let y := jets n Y
  let z := later n X
  idx n (2*y+z) + y + z + stripe 384 n (2^14)
def jr (n X : ℕ) :=
  let x := jets n (earlier X)
  let z := stripe 384 n (2*2^320)
  idx n (x+z) + z
def jetTest (n X Y : ℕ) := narrow 384 n 15 (jl n X Y) (jr n X)

def jlDigit (X Y i : ℕ) :=
  i*(2*raw Y i+raw X (i+1)) + raw Y i + raw X (i+1) + 2^14
def jrDigit (X i : ℕ) := i*(loRaw X i+2*2^320)+2*2^320

variable {n X Y i : ℕ}

lemma jle (u : n ≤ 2175) (X Y : ℕ) : jl n X Y = word (2^384) (jlDigit X Y) n := by
  simp only [jl,idx,jets,later,stripe_eq (by decide : 0 < 384),
    takeWords_eq (by decide : 0 < 384) _ (by decide : 321 ≤ 384),add_zero]
  rw [word_scalar,word_add,weigh_word (by decide) _ (by omega : n ≤ 2^12),
    word_add,word_add,word_add]
  · rfl
  · intro i _
    have a := lane_lt 384 321 Y i
    have b := lane_lt 384 321 X (i+1)
    omega

lemma jre (u : n ≤ 2175) (X : ℕ) : jr n X = word (2^384) (jrDigit X) n := by
  simp only [jr,idx,jets,stripe_eq (by decide : 0 < 384),
    takeWords_eq (by decide : 0 < 384) _ (by decide : 321 ≤ 384),add_zero]
  rw [word_add,weigh_word (by decide) _ (by omega : n ≤ 2^12),word_add]
  · rfl
  · intro i _
    have a := lane_lt 384 321 (earlier X) i
    omega

lemma jl_limit (u : i < 2175) (X Y : ℕ) : jlDigit X Y i < 2^384 := by
  have a : raw Y i < 2^321 := lane_lt ..
  have b : raw X (i+1) < 2^321 := lane_lt ..
  have p := Nat.mul_le_mul u.le (show 2*raw Y i+raw X (i+1) ≤ 3*2^321 by omega)
  unfold jlDigit
  omega

lemma jr_limit (u : i < 2175) (X : ℕ) : jrDigit X i + 2^15 ≤ 2^384 := by
  have a : loRaw X i < 2^321 := lane_lt ..
  have p := Nat.mul_le_mul u.le (show loRaw X i+2*2^320 ≤ 2*2^321 by omega)
  unfold jrDigit
  omega

theorem jetTest_spec (u : n ≤ 2175) (t : jetTest n X Y = true) (h : i < n) :
    |(2*(i:ℤ)+1)*data Y i - ((i:ℤ)*data X (i-1) - ((i:ℤ)+1)*data X (i+1))| ≤ 2^14 := by
  rw [jetTest,jle u,jre u] at t
  obtain ⟨a,b⟩ := narrow_spec (by decide) (by decide)
    (fun _ h => jl_limit (h.trans_le u) X Y) (fun _ h => jr_limit (h.trans_le u) X) t h
  have e : (2*(i:ℤ)+1)*data Y i - ((i:ℤ)*data X (i-1) - ((i:ℤ)+1)*data X (i+1)) =
      (jlDigit X Y i:ℤ) - (jrDigit X i:ℤ) - 2^14 := by
    have v := congrArg (Nat.cast (R:=ℤ)) (prev X i)
    unfold data jlDigit jrDigit
    push_cast at v ⊢
    linarith only [v]
  rw [e,abs_le]
  omega

end SphericalDesigns.Construction.Enclosure

