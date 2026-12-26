import SphericalDesigns.TransitionSinc
import Mathlib.MeasureTheory.Integral.Bochner.Set
namespace SphericalDesigns.Construction.Transition
open Set Real MeasureTheory
noncomputable section
/-- The paper's [1505,πL−1505] positive integration window is not available
for L≤958. Zero central energy suffices for these medium orders. -/
theorem band_window_reversed {L:ℝ}(lp:0<L)(h:L≤958):π*L-1505<1505:=by
  have u:=mul_lt_mul_of_pos_right pi_lt_d6 lp
  nlinarith
/-- Even using the most contracted allowed inner arcs, the full physical
semicircle is covered in this frequency range. No orientation convention on
an interval integral is needed. -/
theorem medium_inner_cover {L:ℝ}(lp:0<L)(h:L≤999):
    Icc 0 (π*L) ⊆ (Icc 0 (1640/(1001/1000):ℝ)) ∪
        Icc (π*L-1640/(1001/1000)) (π*L):=by
  intro y hy;rcases hy with ⟨a,b⟩
  by_cases q:y≤1640/(1001/1000)
  · exact Or.inl ⟨a,q⟩
  · right;refine ⟨?_,b⟩
    have u:=mul_lt_mul_of_pos_right pi_lt_d6 lp
    norm_num at q ⊢;linarith
theorem medium_central_empty {L:ℝ}(lp:0<L)(h:L≤999):
    Icc 0 (π*L) \ (Icc 0 (1640/(1001/1000):ℝ) ∪
        Icc (π*L-1640/(1001/1000)) (π*L)) = ∅:=
  diff_eq_empty.mpr (medium_inner_cover lp h)
theorem medium_central_energy {L:ℝ}(lp:0<L)(h:L≤999)(g:ℝ→ℝ):
    (∫y in Icc 0 (π*L) \ (Icc 0 (1640/(1001/1000):ℝ) ∪
        Icc (π*L-1640/(1001/1000)) (π*L)),g y)=0:=by
  rw[medium_central_empty lp h];simp
end
end SphericalDesigns.Construction.Transition
