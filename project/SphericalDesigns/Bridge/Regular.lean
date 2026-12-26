import SphericalDesigns.Bridge.Preliminary
import SphericalDesigns.PolarManuscriptTail

/-! Removable quotient, symmetry and the physical blend. In particular
the symbol is specified also at the two odd modes k = ±1. -/
namespace SphericalDesigns.Construction.Bridge
open Real Finset Latitude Kernel PolarSinc
open Latitude.Kernel.Characteristic.Wide.PolarGrid
open Complex (I)
open BoxFFT.Conjugation
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 1500000
variable {L n : ℕ} {i : Fin 26}

lemma sinc_conj (z : ℂ) : conj (sincC z) = sincC (conj z) := by
  by_cases h : z = 0
  · simp [h,sincC]
  rw [sincC,sincC,if_neg h,if_neg (by simpa using h),map_div₀,Complex.sin_conj]

lemma dExt_real (H e X u : ℝ) : conj (dExt H e X u) = dExt H e X u := by
  simp only [dExt,aExt,bExt,phiC,map_add,map_mul,map_sub,map_div₀,map_inv₀,
    ←Complex.cos_conj,sinc_conj,Complex.conj_ofReal,map_one,map_ofNat]

lemma q_symm (g : Counts.Grid L n i) (u : ℝ) :
    let q := quotient (quarter L n) (1/L:ℝ) (firstMoment L n)
    q (-(u:ℂ)) = -conj (q (u:ℂ)) := by
  have l : 950 ≤ (L:ℝ) := by exact_mod_cast g.large
  obtain ⟨p,v⟩ := quarter_range g
  have z := physical_zero l p v
  dsimp only [firstMoment]
  by_cases h : u = 0
  · simp only [h,Complex.ofReal_zero,neg_zero,(actual_physical_disk l p v).2,map_zero]
  have a := Complex.ofReal_ne_zero.mpr h
  rw [quotient_away (neg_ne_zero.mpr a) z,quotient_away a z,dExt_even,div_neg,
    map_div₀,dExt_real,Complex.conj_ofReal]

def smoothRequest (L n : ℕ) (u : ℝ) :=
  smoothG L (quarter L n) (ratio L n) ((u/ratio L n:ℝ):ℂ)

lemma smooth_hermitian (g : Counts.Grid L n i) : Hermitian (smoothRequest L n) := by
  intro u
  rw [smoothRequest,smoothRequest,neg_div,smoothG,smoothG,Complex.ofReal_neg,
    mul_neg (ratio L n:ℂ),←Complex.ofReal_mul,← firstMoment,q_symm g]
  simp only [firstMoment,map_mul,Complex.conj_I,←Complex.exp_conj,
    map_div₀,map_neg,map_ofNat,Complex.conj_ofReal]
  ring_nf

def polarFn (L n : ℕ) (s : Bool) :=
  clippedTrace (pairG s L (quarter L n) (ratio L n))

lemma real_pair (g : Counts.Grid L n i) (s : Bool) (x : ℝ) :
    pairG s L (quarter L n) (ratio L n) x =
      request (ratio L n) (smoothRequest L n) s x := by
  let a := ratio L n
  have h : a ≠ 0 := (params g).1.ne'
  have f : smoothRequest L n (a*x) = smoothG L (quarter L n) a x := by
    change smoothG _ _ a ((a*x/a:ℝ):ℂ) = _
    rw [mul_div_cancel_left₀ _ h]
  have e : smoothRequest L n (a*x-a) = smoothG L (quarter L n) a ((x:ℂ)-1) := by
    change smoothG _ _ a (((a*x-a)/a:ℝ):ℂ) = _
    rw [show (a*x-a)/a = x-1 by field_simp,Complex.ofReal_sub,Complex.ofReal_one]
  change pairG s L _ a x = request a _ s x
  unfold request pairG pairAt twoInverse
  rw [f,e,show 1/2*(a*x-(a*x-a))=a/2 by ring,
    show 1/2*(a*x-a)=a*(x-1)/2 by ring,show 1/2*(a*x)=a*x/2 by ring]
  cases s <;> unfold merPart component <;> simp only [Bool.false_eq_true,ite_false,ite_true]
  all_goals push_cast <;> ring

lemma clip_reflect (x : ℝ) : clipped (1-x) = 1-clipped x := by
  have h := cutoffB.sub (x-1/2)
  rw [show 1/2-(x-1/2)=1-x by ring,show 1/2+(x-1/2)=x by ring] at h
  rw [clipped,clipped,h]
  ring

theorem polar_cont (g : Counts.Grid L n i) (s : Bool) : Continuous (polarFn L n s) := by
  obtain ⟨p,v⟩ := quarter_range g
  have l : 950 ≤ (L:ℝ) := by exact_mod_cast g.large
  exact (clipped_smooth (fun _ tl tu => real_pair_analytic s l p v
    (params g).1.le (params g).2.1 tl tu)).continuous

lemma polar_decay (g : Counts.Grid L n i) : Decay (coeffs (polarFn L n)) polarCap := by
  obtain ⟨p,v⟩ := quarter_range g
  have l : 950 ≤ (L:ℝ) := by exact_mod_cast g.large
  obtain ⟨ap,au,_,sa⟩ := params g
  exact fun s _ hk => genuine_symbol_decay s l p v ap.le au sa hk

theorem polar_series (g : Counts.Grid L n i) :
    Series (coeffs (polarFn L n)) (symbol (polarFn L n)) := by
  apply of_decay (polar_cont g) _ (polar_decay g)
  intro s
  apply blended
  intro x
  unfold polarFn clippedTrace
  rw [clip_reflect,real_pair g,real_pair g]
  exact pair_reflect s (ratio L n) (clipped x) (smooth_hermitian g)

theorem polar_eq (g : Counts.Grid L n i) (s : Bool) {x : ℝ}
    (b : x ∈ Set.Icc (-(1/2):ℝ) (1/2)) :
    symbol (polarFn L n) x s = symbol (request (ratio L n) (smoothRequest L n)) x s := by
  have e {t : ℝ} (u : -(1/20) ≤ t) (v : t ≤ 21/20) :
      polarFn L n s t = request (ratio L n) (smoothRequest L n) s t := by
    have c : clipped t = t := (clip_local u v).self_of_nhds
    rw [polarFn,clippedTrace,c,real_pair g]
  unfold symbol Operator.blendF
  by_cases lo : x ≤ -(1/20)
  · rw [blend_low lo,e (t:=x+1) (by linarith only [b.1]) (by linarith only [lo])]
    simp
  by_cases hi : 1/20 ≤ x
  · rw [blend_high hi,e (t:=x) (by linarith only [hi]) (by linarith only [b.2])]
    simp
  rw [e (t:=x) (by linarith) (by linarith),e (t:=x+1) (by linarith) (by linarith)]

end
end SphericalDesigns.Construction.Bridge
