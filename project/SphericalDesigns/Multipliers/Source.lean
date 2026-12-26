import SphericalDesigns.Transform.Polar
import SphericalDesigns.Transform.Done
import SphericalDesigns.Deficit.Samples

/-! Uniform parameter intervals for all retained coefficients.
The polar source is denoted by none, the other columns by some l. -/
namespace SphericalDesigns.Construction.Multipliers
open Real Finset BoxFFT SphereCert.Support Stencil Transform Bridge SphericalDesigns.Wind
open Latitude.Kernel.Operator
noncomputable section
set_option maxHeartbeats 1400000
set_option maxRecDepth 65536

abbrev Family := Option Kind
def trigKind (l : Family) := l.getD (.exterior true)
def constant (l : Family) (j : Fin 4) := l.isNone && decide (j.val ≠ 0)
def weight (a h : ℝ) (l : Family) (j : Fin 4) :=
  if constant l j then 0 else factor a h (trigKind l) * gap a ^ j.val
def data (i : Fin 26) (l : Family) (s : Bool) (j : Fin 4) :=
  match l with
  | none => broad (Deficit.zone i) s
  | some m => Transform.flat m s j.val

def core (L n : ℕ) (l : Family) :=
  match l with
  | none => polarFn L n
  | some m => fn L n m
def c (L n : ℕ) (l : Family) (s : Bool) (k : ℤ) :=
  (physCoeff (core L n l s) k).re

def allowance : Family → ℤ
  | some _ => 13*10^24
  | none => 41*10^29

def acc (L n : ℕ) (i : Fin 26) (l : Family) (s : Bool) (k : ℤ) :=
  ∑ j : Fin 4, weight (ratio L n) (mesh L (2*n+1)) l j * value (data i l s j) k

variable {L n : ℕ} {i : Fin 26} {k : ℤ}

lemma polar_acc (g : Counts.Grid L n i) (big : 1000 ≤ L) (hi : i.val < 25)
    (s : Bool) (q : |k| ≤ 128) :
    |c L n none s k - acc L n i none s k| ≤ (allowance none:ℝ)/10^34 := by
  have z := Transform.polar g big hi s q Deficit.samples_checked polar_rows
  have e : acc L n i none s k =
      (1/sin (ratio L n/2))*value (broad (Deficit.zone i) s) k := by
    unfold acc
    rw [sum_eq_single (0 : Fin 4)]
    · norm_num [weight,constant,trigKind,data,factor]
    · intro j _ h
      have v : j.val ≠ 0 := fun e => h (Fin.ext e)
      simp [weight,constant,v]
    · simp
  rw [e,show (allowance none:ℝ)/10^34=41/10^5 by norm_num [allowance]]
  exact z

lemma ordinary_acc (g : Counts.Grid L n i)
    (h : Range streams 0 512) (m : Kind) (s : Bool) (q : |k| ≤ 128) :
    |c L n (some m) s k - acc L n i (some m) s k| ≤ (allowance (some m):ℝ)/10^34 := by
  have z := physical g s m q h transformed (passed q)
  have e : acc L n i (some m) s k = factor (ratio L n) (mesh L (2*n+1)) m *
      fitted Transform.flat (ratio L n) s m k := by
    unfold acc fitted poly
    rw [Fin.sum_univ_four]
    norm_num [weight,constant,trigKind,data]
    ring
  rw [e,show (allowance (some m):ℝ)/10^34=13/10^10 by norm_num [allowance]]
  exact z

def radius (l : Family) : ℝ := match l with
  | none => Latitude.Kernel.polarCap
  | some m => major m

lemma decays (g : Counts.Grid L n i) (l : Family) (s : Bool) :
    Tail (coeffs (core L n l) s) (radius l) := by
  cases l with
  | none => exact polar_tail g s
  | some m => exact tails g m s

lemma series (g : Counts.Grid L n i) (l : Family) :
    Series (coeffs (core L n l)) (symbol (core L n l)) := by
  cases l with
  | none => exact polar_series g
  | some m => exact Transform.series g m

end
end SphericalDesigns.Construction.Multipliers
