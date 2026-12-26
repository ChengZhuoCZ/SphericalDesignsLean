import SphericalDesigns.Longitude.Orders

/-! Sum over all Fourier orders before estimating any one order. The
full sampled form keeps the east mean and subtracts the north mean
separately on each polygon (including the exceptional split). -/
namespace SphericalDesigns.Construction.Orders
open Finset SphericalDesigns.Mask.Tail SphericalDesigns.Polar Staggered
noncomputable section
set_option maxHeartbeats 950000

variable {t L n : ℕ} {a b σ s v : ℕ → ℝ} {q p : ℕ → ℕ}

def sample (L : ℕ) (y : OscRows t) (θ σ s : ℝ) (dir : Bool) {N : ℕ} (i : Fin N) : ℝ :=
  ringEval (fun j : Slot t => j.2.val+1) (realColumn L y θ σ dir) s i

def realRing (L : ℕ) (y : OscRows t) (θ σ s : ℝ) (N : ℕ) : ℝ :=
  ∑ i : Fin N, ((sample L y θ σ s true i -
      (∑ k : Fin N, sample L y θ σ s true k) / N)^2 + sample L y θ σ s false i ^ 2)

lemma ring_formula (lp : 0 < L) (y : OscRows t) (a σ s : ℝ) (N : ℕ) :
    realRing L y (a/L) σ s N =
      polygonForm N s (fun m => (σ:ℂ)*north L y a m) (east L y a) := by
  have p : (L:ℝ) ≠ 0 := by exact_mod_cast lp.ne'
  simp only [realRing,sample,real_sample L y _ _ _ _ _ lp,mul_div_cancel₀ _ p,
    unit,amp,if_true,Bool.false_eq_true,if_false,one_mul]
  rw [polygonForm,centeredEnergy,rawEnergy,mul_add,sum_add_distrib,mul_sum,mul_sum]
  apply congrArg₂ (·+·)
  · apply sum_congr rfl
    intro i _
    rw [← mul_sum]
    ring
  · apply sum_congr rfl
    intro i _
    ring

def form (L n : ℕ) (q p : ℕ → ℕ) (a b σ s v : ℕ → ℝ) (y : OscRows t) : ℝ :=
  ∑ j ∈ range n, (realRing L y (a j/L) (σ j) (s j) (q j) +
    realRing L y (b j/L) (σ j) (v j) (p j))

def priced (L n : ℕ) (q p : ℕ → ℕ) (a b : ℕ → ℝ) (y : OscRows t) (m : Fin t) (j : ℕ) : ℝ :=
  signedRow (levelN n j) (q j) (p j) (order m)
    (north L y (a j) m) (nativeH (m:=m.val) L (a j/L) (coeff y m))
    (north L y (b j) m) (nativeH (m:=m.val) L (b j/L) (coeff y m))

def scores (L n : ℕ) (q p : ℕ → ℕ) (a b : ℕ → ℝ) (y : OscRows t) (m : Fin t) : ℝ :=
  ∑ j ∈ range n, priced L n q p a b y m j

lemma one_group (lp : 0 < L) (y : OscRows t) (j : ℕ) (hs : |σ j| = 1)
    (ok : admissible (levelN n j) (q j) (p j) (s j) (v j)) (a b : ℕ → ℝ) :
    ∑ m, priced L n q p a b y m j ≤
      realRing L y (a j/L) (σ j) (s j) (q j) + realRing L y (b j/L) (σ j) (v j) (p j) := by
  rw [ring_formula lp,ring_formula lp]
  refine le_trans (le_of_eq ?_) (group_lower ok _ _ _ _)
  apply sum_congr rfl
  intro m _
  exact (signedRow_unit _ _ _ _ (σ j:ℂ) Complex.I _ _ _ _
    (by rw [Complex.norm_real,Real.norm_eq_abs,hs]) Complex.norm_I).symm

theorem scores_lower (lp : 0 < L) (y : OscRows t) (a b : ℕ → ℝ)
    (hs : ∀ j < n, |σ j| = 1)
    (ok : ∀ j < n, admissible (levelN n j) (q j) (p j) (s j) (v j)) :
    ∑ m, scores L n q p a b y m ≤ form L n q p a b σ s v y := by
  unfold scores form
  rw [sum_comm]
  apply sum_le_sum
  intro j hj
  exact one_group lp y j (hs j (mem_range.mp hj)) (ok j (mem_range.mp hj)) a b

structure FrameGrid (L n : ℕ) (q p : ℕ → ℕ) (a b : ℕ → ℝ) : Prop where
  large : 950 ≤ L
  long : L < 2*n+1
  low : 661/1250 ≤ ((2*n+1:ℕ):ℝ)/L/2
  up : ((2*n+1:ℕ):ℝ)/L ≤ 1060/1000
  spacing : 5929/1000 ≤ SphericalDesigns.Wind.mesh L (2*n+1)
  counts : RingCounts L n q p
  sites : SiteBounds L n a b

theorem FrameGrid.high (g : FrameGrid L n q p a b) (lt : t < L)
    (y : OscRows t) (m : Fin t) (high : 310 ≤ order m) :
    191/10^5 * part y m ≤ scores L n q p a b y m := by
  obtain ⟨m,hm⟩ := m
  cases m with
  | zero => simp [order] at high
  | succ r =>
    let i : Fin t := ⟨r+1,hm⟩
    have top : r+2+width i < L := by dsimp [width,i]; omega
    exact all_signed_lower g.counts g.sites g.large top high g.long g.low g.up g.spacing (coeff y i)

def lowSet (t : ℕ) : Finset (Fin t) := univ.filter (fun m => order m < 310)

def deficit (L n : ℕ) (q p : ℕ → ℕ) (a b : ℕ → ℝ) (y : OscRows t) (m : Fin t) : ℝ :=
  scores L n q p a b y m - 17/10000 * part y m

/-- Exact remainder after isolating the finitely many low orders. The
signed lower bound still retains the high-order surplus. -/
theorem FrameGrid.lower (g : FrameGrid L n q p a b) (lt : t < L) (y : OscRows t)
    (hs : ∀ j < n, |σ j| = 1)
    (ok : ∀ j < n, admissible (levelN n j) (q j) (p j) (s j) (v j)) :
    17/10000*‖y‖^2 + (∑ m ∈ lowSet t, deficit L n q p a b y m)
       + 21/10^5 * (∑ m ∈ univ \ lowSet t, part y m) ≤ form L n q p a b σ s v y := by
  have l := g.large
  refine le_trans ?_ (scores_lower (by omega) y a b hs ok)
  let J := lowSet t
  have sub : J ⊆ univ := subset_univ _
  have high (m : Fin t) (h : m ∈ univ \ J) : 191/10^5 * part y m ≤ scores L n q p a b y m := by
    apply g.high lt y
    exact le_of_not_gt fun e => (mem_sdiff.mp h).2 (mem_filter.mpr ⟨mem_univ _,e⟩)
  have k := sum_le_sum high
  rw [← mul_sum] at k
  rw [← parts, ← sum_sdiff sub,← sum_sdiff sub]
  simp only [deficit,sum_sub_distrib,← mul_sum]
  unfold J at k ⊢
  linarith only [k]

theorem FrameGrid.sufficient (g : FrameGrid L n q p a b) (lt : t < L) (y : OscRows t)
    (hs : ∀ j < n, |σ j| = 1)
    (ok : ∀ j < n, admissible (levelN n j) (q j) (p j) (s j) (v j))
    (low : ∀ m, order m < 310 → 17/10000 * part y m ≤ scores L n q p a b y m) :
    17/10000*‖y‖^2 ≤ form L n q p a b σ s v y := by
  have d : 0 ≤ ∑ m ∈ lowSet t, deficit L n q p a b y m :=
    sum_nonneg fun m h => sub_nonneg.mpr (low m (mem_filter.mp h).2)
  have h : 0 ≤ ∑ m ∈ univ \ lowSet t, part y m := sum_nonneg fun _ _ => part_nonneg ..
  linarith only [d,h,g.lower lt y hs ok]

end
end SphericalDesigns.Construction.Orders
