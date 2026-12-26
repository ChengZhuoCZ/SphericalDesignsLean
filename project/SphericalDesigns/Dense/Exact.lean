import SphericalDesigns.Dense.Reflected

/-! From the invariant rows to every harmonic row. There is no
restriction on parity in the conclusion. -/
namespace SphericalDesigns.Dense
open Real Finset Polar
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 2300000
set_option maxRecDepth 8192
variable {A : Chart} {t : ℕ}

def harmonic (A : Chart) (y : Rows t) (m k : ℕ) :=
  ∑ x : Node A, measuredMode m k (shifted (pullback A y) x)

lemma harmonic_real (w : Layout A) (y : Rows t) (m k : ℕ) :
    conj (harmonic A y m k) = harmonic A y m k := by
  rw [harmonic,map_sum]
  conv_rhs => rw [←Equiv.sum_comp (swapY A)]
  apply sum_congr rfl;intro x _
  obtain ⟨a,b⟩ := moved_Y w y x
  simp only [measuredMode,mode_xy,if_true,a,b,map_mul,map_pow,Complex.conj_ofReal]

lemma harmonic_odd (w : Layout A) (y : Rows t) (m k : ℕ) (e : k%2≠0) :
    harmonic A y m k=0 := by
  have v : (-1:ℝ)^k = -1 := by
    rw [show (-1:ℝ)^k = (-1:ℝ)^(k%2) from Difference.sign_mod _,show k%2=1 by omega,pow_one]
  have j : harmonic A y m k = -harmonic A y m k := by
    unfold harmonic
    conv_lhs => rw [←Equiv.sum_comp (swapZ A)]
    rw [←sum_neg_distrib]
    apply sum_congr rfl;intro x _
    obtain ⟨a,b⟩ := moved_Z w y x
    simp [measuredMode,mode_xy,a,b,(RicCert.parity_pair m k _).1,v]
  apply Complex.ext
  · have a := congrArg Complex.re j
    rw [Complex.neg_re] at a;rw [Complex.zero_re];linarith only [a]
  · have a := congrArg Complex.im j
    rw [Complex.neg_im] at a;rw [Complex.zero_im];linarith only [a]

lemma even_zero {w : Move A} (c : cloud t w=0) (i : Modes t) :
    (∑ x, measuredMode i.1.val i.2.val.val (shifted w x)).re=0 := by
  let P := EuclideanSpace.proj (𝕜:=ℝ) i
  have h := congrArg P c
  rw [cloud,map_sum,map_zero] at h
  rw [Complex.re_sum]
  refine Eq.trans ?_ h
  exact sum_congr rfl fun x _ => (observe_mode i (shifted w x)).symm

lemma harmonic_zero (w : Layout A) (y : Rows t) (c : cloud t (pullback A y)=0)
    (m k : ℕ) (a : 0 < m+k) (b : m+k ≤ t) : harmonic A y m k=0 := by
  by_cases e : k%2=0
  · let j : Fin (t+1) := ⟨m,by omega⟩
    let i : Modes t := ⟨j,⟨⟨k,by dsimp [Width,j];omega⟩,a,e⟩⟩
    have r : (harmonic A y m k).re=0 := even_zero c i
    have s := congrArg Complex.im (harmonic_real w y m k)
    rw [Complex.conj_im] at s
    exact Complex.ext r (by rw [Complex.zero_im];linarith only [s])
  · exact harmonic_odd w y m k e

theorem design_of_zero (w : Layout A) (e : A.L=t+1) (y : Rows t)
    (h : ‖pullback A y‖ ≤ radius A) (c : cloud t (pullback A y)=0) : HasSquareDesign t := by
  let σ : Fin ((t+1)^2) ≃ Node A := Fintype.equivOfCardEq (by rw [Fintype.card_fin,w.card,e])
  let p := shifted (pullback A y)
  refine ⟨fun j => p (σ j),(w.shifted_inj _ h).comp σ.injective,?_⟩
  apply exact_of_harmonicResidual (by positivity)
  intro m k a b
  rw [harmonicResidual,Equiv.sum_comp σ (fun x => measuredMode m k (p x))]
  exact harmonic_zero w y c _ _ a b

theorem Ready.design_of_initial {D F : Data} {ps : List Plan} (z : Ready A D F ps)
    (e : A.L=t+1) (u : InitialBound t A) : HasSquareDesign t := by
  obtain ⟨y,a,b⟩ := z.correct e u
  exact design_of_zero (layout z.geo) e y a b

end
end SphericalDesigns.Dense
