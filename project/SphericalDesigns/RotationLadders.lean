import SphericalDesigns.AdditionInvariant
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

open Polynomial
open scoped Polynomial BigOperators
namespace SphericalDesigns.Polar
noncomputable section

structure Dir where
  u : ℂ
  v : ℂ
  z : ℂ
  unit : u*v=1-z^2

def Dir.x (p:Dir) := (p.u+p.v)/2
def Dir.iy (p:Dir) := (p.u-p.v)/2
def yX (p:Dir) (s:ℝ) : ℂ := p.x*(Real.cos s:ℂ)+p.z*(Real.sin s:ℂ)
def yZ (p:Dir) (s:ℝ) : ℂ := p.z*(Real.cos s:ℂ)-p.x*(Real.sin s:ℂ)

lemma complex_pyth (s:ℝ) : (Real.cos s:ℂ)^2+(Real.sin s:ℂ)^2=1 := by
  exact_mod_cast Real.cos_sq_add_sin_sq s

def turnY (p:Dir) (s:ℝ) : Dir where
  u:=yX p s+p.iy
  v:=yX p s-p.iy
  z:=yZ p s
  unit:=by
    have h:=p.unit
    unfold yX yZ Dir.x Dir.iy
    linear_combination h + (((p.u+p.v)/2)^2 +p.z^2)*complex_pyth s

lemma turnY_zero (p:Dir) : turnY p 0=p := by
  cases p; congr 1 <;> simp [turnY,yX,yZ,Dir.x,Dir.iy] <;> ring_nf <;> simp

lemma yXD (p:Dir) (s:ℝ) : HasDerivAt (yX p) (yZ p s) s := by
  convert (((Real.hasDerivAt_cos s).ofReal_comp.const_mul p.x).add
    ((Real.hasDerivAt_sin s).ofReal_comp.const_mul p.z)) using 1
  unfold yZ;push_cast;ring

lemma yZD (p:Dir) (s:ℝ) : HasDerivAt (yZ p) (-(yX p s)) s := by
  convert (((Real.hasDerivAt_cos s).ofReal_comp.const_mul p.z).sub
    ((Real.hasDerivAt_sin s).ofReal_comp.const_mul p.x)) using 1
  unfold yX;push_cast;ring

def fm (p:Dir) (l m:ℕ) (pos:Bool) : ℂ := solidMode l m (if pos then p.u else p.v) p.z
def waveY (p:Dir) (l m:ℕ) (pos:Bool) (s:ℝ) : ℂ := fm (turnY p s) l m pos

lemma waveYSucc (p:Dir) (l m:ℕ) (pos:Bool) (s:ℝ):HasDerivAt (waveY p (l+1) (m+1) pos)
   ((-waveY p (l+1) (m+2) pos s+downCoeff (l+1) m*waveY p (l+1) m pos s)/2) s := by
  let a:=turnY p s
  have hz : HasDerivAt (yZ p) (-(a.u+a.v)/2) s := by
    convert yZD p s using 1;dsimp [a,turnY];ring
  cases pos
  · apply solid_deriv_succ a.u
    · exact (yXD p s).sub_const p.iy
    · simpa [add_comm] using hz
    · simpa [mul_comm] using a.unit
  · exact solid_deriv_succ a.v s l m ((yXD p s).add_const p.iy) hz a.unit

lemma waveYzero (p:Dir) (l:ℕ) (s:ℝ) : HasDerivAt (waveY p l 0 true)
    ((-waveY p l 1 true s-waveY p l 1 false s)/2) s := by
  apply solid_deriv_zero
  convert yZD p s using 1;dsimp [turnY];ring

lemma fm_zero_order (p:Dir) (l:ℕ) : fm p l 0 true=fm p l 0 false := by simp [fm,solidMode]
lemma fm_top (p:Dir) (l:ℕ) (pos:Bool) : fm p l (l+1) pos=0 := by
  have h : legD (l+1) l=0 := iterate_derivative_eq_zero (by simp [legendre_degree])
  simp [fm,solidMode,h]

end
end SphericalDesigns.Polar
