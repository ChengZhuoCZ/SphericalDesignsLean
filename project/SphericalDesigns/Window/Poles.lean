import SphericalDesigns.Window.Linear

/-! The unpaired polar column and pulse, read on the odd cycle. -/
namespace SphericalDesigns.Construction.Window
open Finset Counts Bridge Multipliers Latitude.Kernel
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 65536

def pole (L n : ℕ) (m : Family) := column n (coeffs (core L n m)) 0
def Distant (n : ℕ) (a : Cycle n) (J : ℕ) := ∀ l : ℤ, |l| ≤ J → a ≠ (l:Cycle n)
def only (n : ℕ) (a : Cycle n) (f : ℤ → ℝ) (l : ℤ) := if a=(l:Cycle n) then f l else 0

variable {n L J : ℕ} {i : Fin 26} {a : Cycle n} {r l h : ℝ}

lemma pole_sum (g : Grid L n i) (m : Family) (s : Bool) (a : Cycle n) :
    HasSum (only n a (c L n m s)) (pole L n m s a) := by
  have p := column_hasSum (series g m) s a 0
  simp only [Nat.cast_zero,sub_eq_zero] at p
  exact p

lemma only_le (L : ℕ) (m : Family) (s : Bool) (a : Cycle n) (l : ℤ) :
    |only n a (c L n m s) l| ≤ ‖coeffs (core L n m) s l‖*1 := by
  rw [only,mul_one]
  split
  · exact Complex.abs_re_le_norm _
  · rw [abs_zero];exact norm_nonneg _

lemma distant_pole (g : Grid L n i) (m : Family) (s : Bool) (p : 124 ≤ J)
    (u : Distant n a J) : |pole L n m s a| ≤ tail (Multipliers.radius m) J := by
  simpa only [mul_one] using cut_empty (decays g m s) (pole_sum g m s a)
    (by norm_num : (0:ℝ) ≤ 1) (only_le L m s a) p (fun l hl => if_neg (u l hl))

lemma close_pole (g : Grid L n i) (m : Family) (s : Bool) (x : ℤ) (hx : |x| ≤ 128) :
    |pole L n m s x - c L n m s x| ≤ tail (Multipliers.radius m) 380 := by
  have h := g.length
  let σ := fun j : ℕ => x+j
  have select (l : ℤ) (u : |l| ≤ (380:ℕ)) (v : only n (x:Cycle n) (c L n m s) l ≠ 0) :
      ∃ j < 1, σ j = l := by
    have t : (x:Cycle n) = l := by
      by_contra q;exact v (if_neg q)
    have z := no_wrap (n:=n) (a:=x) (b:=l)
      (by rw [abs_le] at hx u;rw [abs_lt];omega) t
    exact ⟨0,by decide,by simp [σ,z]⟩
  have z := cut (decays g m s) (pole_sum g m s (x:Cycle n)) (by norm_num : (0:ℝ) ≤ 1)
    (only_le L m s _) (by decide : 124 ≤ 380) 1 σ
    (fun j k w => by unfold σ at w;omega) select
  simpa [σ,only] using z

def start (L n : ℕ) (s : Bool) (a : Cycle n) (l h : ℝ) :=
  l*defect L n s a + h*north L n s a
def model (L n : ℕ) (s : Bool) (x : ℤ) (l h : ℝ) :=
  l*c L n none s x + h*c L n (some .pulse) s x
def rate (J : ℕ) :=
  tail (Multipliers.radius none) J + 860*tail (Multipliers.radius (some .pulse)) J

lemma pay {p q x y : ℝ} (hl : |l| ≤ r) (hh : |h| ≤ r*860)
    (u : |x| ≤ p) (v : |y| ≤ q) : |l*x+h*y| ≤ r*(p+860*q) := by
  refine (abs_add_le ..).trans ?_
  rw [abs_mul,abs_mul]
  exact (add_le_add (mul_le_mul hl u (abs_nonneg _) ((abs_nonneg _).trans hl))
    (mul_le_mul hh v (abs_nonneg _) ((abs_nonneg _).trans hh))).trans_eq (by ring)

lemma far_start (g : Grid L n i) (s : Bool) (p : 124 ≤ J) (u : Distant n a J)
    (hl : |l| ≤ r) (hh : |h| ≤ r*860) : |start L n s a l h| ≤ r*rate J :=
  pay hl hh (distant_pole g none s p u) (distant_pole g (some .pulse) s p u)

lemma small_start (g : Grid L n i) (s : Bool) (x : ℤ) (hx : |x| ≤ 128)
    (hl : |l| ≤ r) (hh : |h| ≤ r*860) :
    |start L n s x l h - model L n s x l h| ≤ r*rate 380 := by
  rw [start,model,add_sub_add_comm,←mul_sub,←mul_sub]
  exact pay hl hh (close_pole g none s x hx) (close_pole g (some .pulse) s x hx)

lemma rate_close : rate 380 ≤ 1/10^8 := by
  norm_num [rate,tail,Multipliers.radius,polarCap,Transform.major]
lemma rate_far : rate 127 ≤ 3/10^4 := by
  norm_num [rate,tail,Multipliers.radius,polarCap,Transform.major]

end
end SphericalDesigns.Construction.Window
