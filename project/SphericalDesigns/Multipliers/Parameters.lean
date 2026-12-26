import SphericalDesigns.Multipliers.Source

namespace SphericalDesigns.Construction.Multipliers
open Real Finset BoxFFT SphereCert.Support Stencil Transform Bridge SphericalDesigns.Wind
noncomputable section
set_option maxHeartbeats 1400000
set_option maxRecDepth 65536

def powBox (b : ZBox) : ℕ → ZBox
  | 0 => Deficit.one
  | n+1 => mulOut B (powBox b n) b
lemma pow_holds {b : ZBox} {x : ℝ} (h : b.Holds B x) (n : ℕ) :
    (powBox b n).Holds B (x^n) := by
  induction n with
  | zero => rw [pow_zero];exact Deficit.one_true
  | succ n ih => rw [pow_succ];exact mulOut_sound bpos ih h

def sinBox (i : Fin 26) := (trig30 (divPos (Deficit.ratioCell i) 2)).1
def reciprocal (i : Fin 26) := invPosB B (sinBox i)
def meshBox (i : Fin 26) := intMulB (Deficit.quarterCell i) 4
def gapBox (i : Fin 26) := subB (Deficit.ratioCell i) (rq Stencil.center)

def factorBox (i : Fin 26) : Kind → ZBox
  | .exterior _ => reciprocal i
  | .mass => mulOut B (meshBox i) (reciprocal i)
  | .power k => mulOut B (powBox (Deficit.ratioCell i) k.val) (reciprocal i)
  | .pulse => Deficit.one

def param (i : Fin 26) (l : Family) (j : Fin 4) :=
  if constant l j then Deficit.zero
  else mulOut B (factorBox i (trigKind l)) (powBox (gapBox i) j.val)

variable {L n : ℕ} {i : Fin 26}
set_option maxHeartbeats 0 in
lemma separated : ∀ i, 0 < (sinBox i).lo := by decide +kernel

lemma sin_ok (g : Counts.Grid L n i) : (sinBox i).Holds B (sin (ratio L n/2)) := by
  have h := divPos_sound (by decide : 0 < (2:ℤ)) (Deficit.ratio_ok g)
  rw [Int.cast_ofNat] at h
  exact (tpos h (by linarith only [(params g).1]) (by linarith only [(params g).2.1])).1

lemma mesh_ok (g : Counts.Grid L n i) : (meshBox i).Holds B (mesh L (2*n+1)) := by
  have a := intMulB_sound 4 (Deficit.quarter_ok g)
  rw [Int.cast_ofNat,quarter_eq g.positive,div_mul_cancel₀ _ (by norm_num)] at a
  exact a

lemma factor_ok (g : Counts.Grid L n i) (m : Kind) :
    (factorBox i m).Holds B (factor (ratio L n) (mesh L (2*n+1)) m) := by
  have r := invPosB_sound bpos (separated i) (sin_ok g)
  cases m with
  | exterior _ => exact r
  | power k =>
    rw [factor,←mul_one_div]
    exact mulOut_sound bpos (pow_holds (Deficit.ratio_ok g) k.val) r
  | mass =>
    rw [factor,←mul_one_div]
    exact mulOut_sound bpos (mesh_ok g) r
  | pulse => exact Deficit.one_true

lemma param_ok (g : Counts.Grid L n i) (l : Family) (j : Fin 4) :
    (param i l j).Holds B (weight (ratio L n) (mesh L (2*n+1)) l j) := by
  unfold param weight
  split
  · simp [Deficit.zero,ZBox.Holds]
  · exact mulOut_sound bpos (factor_ok g _)
      (pow_holds (sub_ok (Deficit.ratio_ok g) (rq_sound _)) j.val)

def mid (b : ZBox) := (b.lo+b.hi)/2
def dev (b : ZBox) := b.hi-mid b

lemma center_bound {b : ZBox} {x : ℝ} (h : b.Holds B x) :
    |(10:ℝ)^20*x-mid b| ≤ dev b := by
  have a : (mid b:ℝ)*2 ≤ (b.lo:ℝ)+b.hi := by
    exact_mod_cast floorMul_le (b.lo+b.hi) (by decide : 0 < (2:ℤ))
  unfold ZBox.Holds at h
  norm_num only [B,precision,Int.cast_natCast,Nat.cast_pow,Nat.cast_ofNat] at h
  rw [dev,Int.cast_sub,abs_le]
  constructor <;> linarith only [a,h.1,h.2]

end
end SphericalDesigns.Construction.Multipliers
