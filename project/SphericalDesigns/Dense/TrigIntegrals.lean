import SphericalDesigns.Dense.Discrete
import SphericalDesigns.LatitudeIntegral

/-! Continuous representatives for the two trigonometric kernels.
The horizontal kernel is regularized *before* integration by
subtracting the polar constant. -/
namespace SphericalDesigns.Dense
open Finset Real MeasureTheory
open scoped Interval
noncomputable section
set_option maxHeartbeats 2100000
set_option maxRecDepth 8192

def Cfun (n : ℕ) (θ : ℝ) := sin θ*cos (2*n*θ)/4
def Rfun : ℕ → ℝ → ℝ
  | 0 => fun _ => 0
  | n+1 => fun θ => Rfun n θ - sin ((2*n+1)*θ)/2
def Cint (n : ℕ) := ∫ θ in (0:ℝ)..π, Cfun n θ
def Rint (n : ℕ) := ∫ θ in (0:ℝ)..π, Rfun n θ

lemma Ccont (n : ℕ) : Continuous (Cfun n) := by unfold Cfun;fun_prop

lemma Rcont (n : ℕ) : Continuous (Rfun n) := by
  induction n with
  | zero => exact continuous_const
  | succ n ih =>
    rw [Rfun];exact ih.sub (by fun_prop)

lemma Rfun_mul (n : ℕ) (θ : ℝ) : 4*sin θ*Rfun n θ = cos (2*n*θ)-1 := by
  induction n with
  | zero => simp [Rfun]
  | succ n ih =>
    have a := cos_sub ((2*n+1)*θ) θ
    rw [show (2*(n:ℝ)+1)*θ-θ=2*n*θ by ring] at a
    rw [Rfun,Nat.cast_succ,show 2*((n:ℝ)+1)*θ = (2*n+1)*θ+θ by ring,cos_add]
    linarith only [a,ih]

lemma Cint_eq (n : ℕ) : Cint n = 1/(2*(1-4*(n:ℝ)^2)) := by
  have v := Grid.cos_latitude_even (k:=2*n) ⟨n,by ring⟩
  push_cast at v
  rw [Cint,Cfun_def,intervalIntegral.integral_div]
  rw [show 1/(2*(1-4*(n:ℝ)^2)) = 1/(1-(2*(n:ℝ))^2)/2 by rw [div_div];congr 1;ring,←v]
  ring
where
  Cfun_def : Cfun n = fun θ => sin θ*cos (2*n*θ)/4 := rfl

lemma Rint_zero : Rint 0 = 0 := by simp [Rint,Rfun]

lemma Rint_succ (n : ℕ) : Rint (n+1) = Rint n - 1/(2*n+1) := by
  have v := Grid.sin_frequency_integral (2*n+1)
  rw [(show Odd (2*(n:ℤ)+1) from ⟨n,rfl⟩).neg_one_zpow] at v
  push_cast at v
  rw [Rint,Rfun,intervalIntegral.integral_sub ((Rcont n).intervalIntegrable ..)
    (Continuous.intervalIntegrable (by fun_prop) _ _),intervalIntegral.integral_div,v,Rint]
  ring

def normIndex (j : ℕ) := (j-512)+(512-j)

lemma Cint_error (j : ℕ) (h : j < 1536) :
    |(cd j:ℝ)/2^164-Cint (normIndex j)| ≤ 1/2^164 := by
  let a : ℤ := 1-4*(normIndex j:ℤ)^2
  have k : |cd j*a-2^163| ≤ |a| := (raw j h).2.2.2.2.1
  have e : |(cd j:ℝ)*a-2^163| ≤ |(a:ℝ)| := by exact_mod_cast k
  have b : a ≠ 0 := by unfold a;omega
  have t : (a:ℝ) ≠ 0 := by exact_mod_cast b
  have m : (a:ℝ) = 1-4*(normIndex j:ℝ)^2 := by unfold a;push_cast;rfl
  rw [Cint_eq,←m]
  apply le_of_mul_le_mul_right _ (abs_pos.mpr t)
  rw [←abs_mul,sub_mul,div_mul_eq_mul_div,show 1/(2*(a:ℝ))*a=1/2 by field_simp]
  rw [abs_le] at e ⊢
  constructor <;> linarith only [e.1,e.2]

lemma Rint_error0 (n : ℕ) (h : n < 1024) :
    |(rd (512+n):ℝ)/2^164-Rint n| ≤ (n:ℝ)*(1/2^164) := by
  induction n with
  | zero =>
    have z := (raw 512 (by omega)).2.2.2.2.2
    norm_num at z
    rw [Rint_zero];simp [z]
  | succ n ih =>
    have t := (raw (512+(n+1)) (by omega)).2.2.2.2.2
    rw [show 512+(n+1)-512+(512-(512+(n+1))) = n+1 by omega,
      if_neg (by omega),show 512+(n+1)-1=512+n by omega] at t
    have w : |((rd (512+(n+1)):ℝ)-rd (512+n))*(2*(n+1:ℝ)-1)+2^164| ≤ 2*(n+1:ℝ)-1 := by
      exact_mod_cast t
    have e : |((rd (512+(n+1)):ℝ)-rd (512+n))/2^164 + 1/(2*n+1)| ≤ 1/2^164 := by
      have v : 0 < (2*(n:ℝ)+1) := by positivity
      apply le_of_mul_le_mul_right _ (abs_pos.mpr v.ne')
      rw [←abs_mul,add_mul,div_mul_cancel₀ _ v.ne',abs_of_pos v]
      rw [abs_le] at w ⊢
      constructor <;> linarith only [w.1,w.2]
    rw [Rint_succ,Nat.cast_succ]
    have g := ih (by omega)
    rw [abs_le] at e g ⊢
    constructor <;> linarith only [e.1,e.2,g.1,g.2]

theorem Rint_error (j : ℕ) (h : j < 1536) :
    |(rd j:ℝ)/2^164-Rint (normIndex j)| ≤ 1024/2^164 := by
  have n : normIndex j < 1024 := by unfold normIndex;omega
  rw [(raw j h).2.2.2.1]
  have q : (normIndex j:ℝ) < 1024 := by exact_mod_cast n
  exact (Rint_error0 _ n).trans (by linarith only [q])

end
end SphericalDesigns.Dense
