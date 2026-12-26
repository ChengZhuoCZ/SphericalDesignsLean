import SphericalDesigns.Moments.Stability

/-! At endpoint T write b=t/1000. All three unscaled integral
tables have common denominator 2·1000³·(10⁹⁶)². Consequently only
the Wronskian quotient requires a rounded value. -/
namespace SphericalDesigns.Construction.Moments
open Bessel
set_option maxHeartbeats 2100000

abbrev Grid := ℕ → ℕ → ℤ

def ze (i : ℕ) : ℤ := (i:ℤ)*((i:ℤ)+1)
def zd (t : ℤ) (Z : ℕ → ℤ) (i : ℕ) := 1000*(i:ℤ)*Z i-t*Z (i+1)
def zw (t : ℤ) (Z : ℕ → ℤ) (i k : ℕ) :=
  2000*t*(zd t Z i*Z k-Z i*zd t Z k)
def zlast (t : ℤ) (Z : ℕ → ℤ) (i k : ℕ) :=
  2*t^2*(1000*Z i*Z k+zd t Z i*Z k+Z i*zd t Z k)

def zdiag (t : ℤ) (Z : ℕ → ℤ) (i : ℕ) (a a' : ℤ) :=
  (ze i-ze (i+1))*(a-a'-2000000*t*Z i*Z (i+1))-zw t Z i (i+1)

def zstep (t : ℤ) (Z : ℕ → ℤ) (i k : ℕ) (a a' : ℤ) :=
  (ze i-ze (k+1))*(a'+a)-(2*(k:ℤ)+3)*zw t Z i (k+1)

def zadj (t : ℤ) (Z : ℕ → ℤ) (i : ℕ) (a : ℤ) :=
  ((i:ℤ)+1)*a - 1000*t^2*(Z i)^2

def zhigh (t : ℤ) (Z : ℕ → ℤ) (i : ℕ) (h' c : ℤ) :=
  h' + 2*t^3*Z i*Z (i+1)-c

structure IntegerCheck (t : ℤ) (Z : ℕ → ℤ) (a c h : Grid) : Prop where
  seed₁ : a 2160 0 = 0
  seed₃ : h 2160 0 = 0
  down₁ : ∀ i < 2160, |zdiag t Z i (a i 0) (a (i+1) 0)| ≤ 2^40
  step₁ : ∀ i j, col i j+2 ≤ 2160 →
    |zstep t Z i (col i j) (a i j) (a i (j+1))| ≤ 2^40
  adj : ∀ i ≤ 2160, c i 0 = zadj t Z i (a i 0)
  step₂ : ∀ i j, col i j+2 ≤ 2160 →
    c i (j+1)+c i j = (2*(col i j:ℤ)+5)*a i (j+1)
  down₃ : ∀ i < 2160, h i 0 = zhigh t Z i (h (i+1) 0) (c i 0)
  step₃ : ∀ i j, col i j+2 ≤ 2160 →
    h i (j+1)+h i j = (2*(col i j:ℤ)+3)*c i j

noncomputable section

def base (t : ℤ) := (t:ℝ)/1000
def readZ (Z : ℕ → ℤ) (i : ℕ) := (Z i:ℝ)/10^96
def R : ℝ := 2*10^201
def read (a : Grid) (i j : ℕ) := (a i j:ℝ)/R

variable {i j k : ℕ} {t : ℤ} {Z : ℕ → ℤ} {a c h : Grid}

lemma scaled_error {e : ℤ} {x : ℝ} (check : |e| ≤ 2^40) (eq : (e:ℝ) = R*x) :
    |x| ≤ 1/10^60 := by
  have u := (Int.cast_le (R:=ℝ)).mpr check
  push_cast at u
  rw [eq,abs_mul,abs_of_pos (by norm_num [R] : 0 < R)] at u
  unfold R at u
  linarith only [u]

lemma ze_real (i : ℕ) : (ze i:ℝ) = eigen i := by simp [ze,eigen]
lemma zw_real (t : ℤ) (Z : ℕ → ℤ) (i k : ℕ) :
    (zw t Z i k:ℝ) = R*cross i k (base t) (readZ Z) := by
  unfold zw zd cross factor readZ base R
  push_cast
  ring

lemma zlast_real (t : ℤ) (Z : ℕ → ℤ) (i k : ℕ) :
    (zlast t Z i k:ℝ) = 2*R*last i k (base t) (readZ Z) := by
  unfold zlast zd last factor readZ base R
  push_cast
  ring

theorem IntegerCheck.model (e : IntegerCheck t Z a c h) (p : Input (base t) (readZ Z)) :
    Model (base t) (readZ Z) (read a) (read c) (read h) := by
  refine ⟨p,by simp [read,e.seed₁],by simp [read,e.seed₃],?_,?_,?_,?_,?_,?_⟩
  · intro i hi
    apply scaled_error (e.down₁ i hi)
    unfold zdiag read
    push_cast
    rw [ze_real,ze_real,zw_real]
    unfold base R readZ
    ring
  · intro i j u
    apply scaled_error (e.step₁ i j u)
    unfold zstep read
    push_cast
    rw [ze_real,ze_real,zw_real]
    unfold R
    ring
  · intro i hi
    rw [read,e.adj i hi]
    unfold zadj read readZ base R
    push_cast
    ring
  · intro i j u
    have v := congrArg (Int.cast (R:=ℝ)) (e.step₂ i j u)
    unfold read
    rw [←add_div]
    push_cast at v
    rw [v,mul_div_assoc]
  · intro i hi
    rw [read,e.down₃ i hi]
    unfold zhigh read readZ base R
    push_cast
    ring
  · intro i j u
    have v := congrArg (Int.cast (R:=ℝ)) (e.step₃ i j u)
    unfold read
    rw [←add_div]
    push_cast at v
    rw [v,mul_div_assoc]

end
end SphericalDesigns.Construction.Moments
