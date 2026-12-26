import SphericalDesigns.Box954.HighForm
import SphericalDesigns.Box954.SixFrameCriterion
import SphericalDesigns.TransitionBudget

/-! The six source functionals separated by longitude order, with the
actual normalization of the real cosine and sine coefficients. -/
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.High
open Real Finset SphericalDesigns.Polar Staggered Orders Initial.Lanes
open scoped RealInnerProductSpace ComplexConjugate
noncomputable section
set_option maxHeartbeats 1400000
set_option maxRecDepth 65536

variable {t : ℕ}

def modePair (y : OscRows t) (f : ℕ → ℕ → ℂ) (m : Fin t) : ℝ :=
  ∑ k : Fin (Orders.width m+1), (conj (Orders.test y (degree m k)) *
    f (order m) ((degree m k).1.val+1)).re

lemma pair_all (y : OscRows t) (f : ℕ → ℕ → ℂ) :
    ⟪y,packRates t f⟫ = ∑ m, modePair y f m := by
  let g (s : Orders.Slot t) := (conj (Orders.test y s) * f (s.2.val+1) (s.1.val+1)).re
  have e : ⟪y,packRates t f⟫ = ∑ s, g s := by
    rw [EuclideanSpace.inner_eq_star_dotProduct]
    unfold dotProduct
    simp only [Pi.star_apply,star_trivial,Fintype.sum_sigma]
    apply sum_congr rfl
    intro d _
    rw [Fintype.sum_prod_type]
    apply sum_congr rfl
    intro m _
    simp only [Fintype.sum_bool,g,Orders.test,Complex.mul_re,Complex.conj_re,Complex.conj_im,
      packRates]
    change (f (m.val+1) (d.val+1)).im * y ⟨d,m,true⟩ +
      (f (m.val+1) (d.val+1)).re * y ⟨d,m,false⟩ = _
    ring
  rw [e,← Equiv.sum_comp (bySlot t),Fintype.sum_sigma]
  rfl

def key : Fin 6 → Fin 953 := ![12,14,23,33,41,49]

lemma key_inj : Function.Injective key := by
  change ∀ ⦃a b : Fin 6⦄, key a = key b → a = b
  decide +kernel

lemma keys (m : Fin 953) : m ∈ univ.image key ↔ order m ∈ six := by
  simp only [mem_image,mem_univ,true_and,six,mem_insert,mem_singleton,order]
  constructor
  · rintro ⟨i,rfl⟩
    fin_cases i <;> decide
  · rintro (e|e|e|e|e|e)
    · exact ⟨0,Fin.ext (show 12 = m.val by omega)⟩
    · exact ⟨1,Fin.ext (show 14 = m.val by omega)⟩
    · exact ⟨2,Fin.ext (show 23 = m.val by omega)⟩
    · exact ⟨3,Fin.ext (show 33 = m.val by omega)⟩
    · exact ⟨4,Fin.ext (show 41 = m.val by omega)⟩
    · exact ⟨5,Fin.ext (show 49 = m.val by omega)⟩

lemma pair_six (q : chartCell) (y : OscRows 953) :
    ⟪y,sixVector q⟫ = ∑ i, modePair y (firstPart q) (key i) := by
  rw [sixVector,pair_all]
  rw [← sum_subset (subset_univ (univ.image key)) (f:=modePair y (firstSix q)) (by
    intro m _ h
    simp [modePair,firstSix,mt (keys m).mpr h])]
  rw [sum_image (key_inj.injOn)]
  apply sum_congr rfl
  intro i _
  have h := (keys (key i)).mp (mem_image_of_mem key (mem_univ _))
  simp [modePair,firstSix,h]

end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.High
