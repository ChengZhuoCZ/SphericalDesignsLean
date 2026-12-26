import SphericalDesigns.Dense.ZonalNorm

/-! Use the genuine continuous gradient norm of a complete spherical
channel, including order zero. The band endpoint h may exceed m. -/
namespace SphericalDesigns.Dense
open Finset Real MeasureTheory SphericalDesigns.Polar
open scoped Interval
noncomputable section
set_option maxHeartbeats 2300000
set_option maxRecDepth 8192

def Nval (m k : ℕ) (v : Fin (k+1) → ℝ) (θ : ℝ) := ∑ i, v i*northCol m i θ
def Eval (m k : ℕ) (v : Fin (k+1) → ℝ) (θ : ℝ) :=
  (m:ℝ)*channel m k v θ / sin θ

structure Native (d p m k : ℕ) (v : Fin (k+1) → ℝ) (x : Vec) : Prop where
  clean : m=0 → x 0=0
  moments : Difference.Moments d p m x
  north : ∀ θ, dot d x (waveD p θ) = flipSign p * Nval m k v θ
  value : m≠0 → ∀ θ, expand d p x θ = channel m k v θ
  south : ∀ θ, m * dot d x (waveF p θ) / sin θ = Eval m k v θ

variable {D : Data} {d p m k l h : ℕ} {v : Fin (k+1) → ℝ} {x : Vec}

lemma evenBand.native (q : evenBand k v) (u : m+k < D.L) (e : m%2=D.p) :
    ∃ x, Native (dim D) D.p m k v x := by
  obtain ⟨y,b⟩ := q.expand u e
  have eq (θ : ℝ) : dot (dim D) y (waveD D.p θ) = flipSign D.p * Nval m k v θ := by
    have t := deriv_expand (dim D) D.p y θ
    rw [b] at t
    have p : Nval m k v θ = flipSign D.p * dot (dim D) y (waveD D.p θ) :=
      (channel_north m k v θ).unique t
    rw [p,←mul_assoc,flipSign_sq,one_mul]
  by_cases a : m=0
  · subst m
    let x := fun j => if j=0 then 0 else y j
    refine ⟨x,fun _ => rfl,by intro i h;omega,?_,by simp,by simp [Eval]⟩
    intro θ
    rw [←eq]
    apply dot_congr
    intro i _
    by_cases p : i=0
    · simp [x,p,waveD,freq,←e]
    · simp [x,p]
  · exact ⟨y,fun t => (a t).elim,moments_of_expand b,eq,
      fun _ => congrFun b,fun θ => by rw [Eval,←b];rfl⟩

lemma Native.pole (y : Native d p m k v x) (w : h≠0 → m≠0) :
    h=0 ∨ p≠0 ∨ ∑ i ∈ range d, x i = 0 := by
  by_cases b : h=0
  · exact Or.inl b
  right;by_cases e : p=0
  · right;simpa using y.moments 0 (Nat.pos_of_ne_zero (w b)) (by omega)
  · exact Or.inl e

theorem Native.integral (y : Native d p m k v x) (a : d ≤ 512) (n : m ≤ h)
    (w : h≠0 → m≠0) (t : m=0 → v 0=0) :
    ∑ i, v i^2 ≤ ∫ θ in (0:ℝ)..π, timeForm d p h x θ := by
  rw [←density_int v t]
  apply intervalIntegral.integral_mono_on_of_le_Ioo (μ:=volume) pi_pos.le
    (Continuous.intervalIntegrable (by
      exact (continuous_sin.div_const 2).mul ((density_cont ..).comp continuous_cos)) _ _)
    ((time_cont ..).intervalIntegrable ..)
  intro θ hθ
  have r := (sin_pos_of_pos_of_lt_pi hθ.1 hθ.2)
  rw [time_eval a (y.pole w) r.ne',density_eval _ _ _ r.ne',y.north,
    ←show Nval m k v θ = ∑ i, v i*northCol m i θ by rfl,mul_pow,show flipSign p ^ 2 = 1 by
      rw [sq,flipSign_sq],one_mul]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply add_le_add le_rfl
  change (Eval m k v θ)^2 ≤ _
  rw [←y.south,div_pow,div_pow,mul_pow,mul_pow]
  exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right
    (pow_le_pow_left₀ (Nat.cast_nonneg _) (by exact_mod_cast n) 2) (sq_nonneg _)) (sq_nonneg _)

lemma Native.bound {A : Chart} (q : Layout A) (vD : Shape D) (e : Match A p D)
    (y : Native (dim D) p m k v x) (r : m < D.L) (o : m%2 = D.p) (u : m=0 → v 0=0)
    (b : polynomialOk (dim D) p D.bank.poly = true)
    (k1 : l ≤ m) (n : m ≤ h) (t : h < D.L) (z : l=0 → h=0) {bs : List Batch}
    (w : ∀ i < dim D, ∀ j < dim D, |err D l h bs i j| ≤ 2^155) :
    A.margin*(∑ i, v i^2) ≤ collected A (dim D) p l h x := by
  exact (mul_le_mul_of_nonneg_left (y.integral vD.width.2 n (by intros;omega) u)
    (Nat.cast_nonneg A.margin)).trans
    (to_integral q vD e r o k1 n t b y.moments (fun s => y.clean (by omega)) w)

end
end SphericalDesigns.Dense
