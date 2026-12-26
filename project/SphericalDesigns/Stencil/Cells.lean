import SphericalDesigns.Stencil.Fit
import SphericalDesigns.LatitudeNonlinearGrid

namespace SphericalDesigns.Construction.Stencil
open Real Latitude Kernel BoxFFT SphereCert.Support
open Complex (I)
noncomputable section
set_option maxHeartbeats 1300000
set_option maxRecDepth 65536

def scalePref (s : Bool) (q : Box) :=
  if s then q else cmI ⟨divPos q.re 2,divPos q.im 2⟩

lemma scalePref_ok (s : Bool) {q : Box} {z : ℂ} (h : Holds B q z) :
    Holds B (scalePref s q) (basePref s*z) := by
  cases s
  · simp only [scalePref,Bool.false_eq_true,ite_false,basePref]
    rw [div_mul_eq_mul_div,mul_div_assoc]
    apply cmI_ok
    simpa only [Holds,Complex.div_ofNat_re,Complex.div_ofNat_im,Int.cast_ofNat] using
      And.intro (divPos_sound (by decide : 0 < (2:ℤ)) h.1)
        (divPos_sound (by decide : 0 < (2:ℤ)) h.2)
  · simpa only [scalePref,basePref,ite_true,one_mul]

def slopeBox (s : Bool) (t : ℚ) :=
  if s then tcB false (center*t) else negB (tcB true (center*t))

def jetBox (j : ℕ) (s : Bool) (t : ℚ) :=
  match j with
  | 0 => tcB s (center*t)
  | 1 => mulOut B (rq t) (slopeBox s t)
  | 2 => negB (mulOut B (rq (t^2/2)) (tcB s (center*t)))
  | _ => negB (mulOut B (rq (t^3/6)) (slopeBox s t))

lemma jet_ok (j : ℕ) (s : Bool) (t : ℚ) (ht : |(t:ℝ)| ≤ 1) :
    (jetBox j s t).Holds B (jet j s t) := by
  have v : |((center*t:ℚ):ℝ)| ≤ 4 := by
    rw [Rat.cast_mul,abs_mul]
    have c : |(center:ℝ)| ≤ 4 := by norm_num [center]
    exact (mul_le_mul c ht (abs_nonneg _) (by norm_num)).trans (by norm_num)
  have w (s : Bool) := tc_ok s _ v
  simp only [Rat.cast_mul] at w
  have p : (slopeBox s t).Holds B (slope s (center*t)) := by
    cases s
    · exact negB_sound (w true)
    · exact w false
  match j with
  | 0 => exact w s
  | 1 => exact mulOut_sound bpos (rq_sound _) p
  | 2 =>
    have h := rq_sound (t^2/2)
    push_cast at h
    exact negB_sound (mulOut_sound bpos h (w s))
  | k+3 =>
    have h := rq_sound (t^3/6)
    push_cast at h
    exact negB_sound (mulOut_sound bpos h p)

def orderBox (j : ℕ) (s : Bool) (n : ℕ) (x : ℚ) :=
  scalePref s (addB (realScale (jetBox j s (x/2)) (nonlinearCell n (x-1)))
    (cmneg (realScale (jetBox j s ((x-1)/2)) (nonlinearCell n x))))

lemma order_ok (j : ℕ) (s : Bool) (n : ℕ) (x : ℚ) (b : -(1/2:ℝ) ≤ x) (u : (x:ℝ) ≤ 3/2) :
    Holds B (orderBox j s n x) (order (jet j) s n x) := by
  have h := jet_ok j s (x/2) (by push_cast;rw [abs_le];constructor <;> linarith)
  have g := jet_ok j s ((x-1)/2) (by push_cast;rw [abs_le];constructor <;> linarith)
  have v := nonlinear_ok n (x-1)
  push_cast at h g v
  rw [order,sub_eq_add_neg (_ * _ : ℂ)]
  exact scalePref_ok s (hadd (realScale_ok h v)
    (cmneg_ok (realScale_ok g (nonlinear_ok n x))))

def outsideBox (j : ℕ) (s c : Bool) (x : ℚ) :=
  if s=c then jetBox j true (x-1/2)
  else if s then intMulB (subB (jetBox j false (x-1/2)) (jetBox j false (1/2))) 2
  else divPos (plusB (jetBox j false (x-1/2)) (jetBox j false (1/2))) 2

lemma outside_ok (j : ℕ) (s c : Bool) (x : ℚ) (b : -(1/2:ℝ) ≤ x) (u : (x:ℝ) ≤ 3/2) :
    (outsideBox j s c x).Holds B (outside (jet j) s c x) := by
  have h (s : Bool) := jet_ok j s (x-1/2) (by push_cast;rw [abs_le];constructor <;> linarith)
  have g := jet_ok j false (1/2) (by norm_num)
  push_cast at h g
  unfold outsideBox outside
  split_ifs
  · exact h true
  · simpa only [Int.cast_ofNat,mul_comm _ (2:ℝ)] using intMulB_sound 2 (sub_ok (h false) g)
  · exact divPos_sound (by decide : 0 < (2:ℤ)) (plusB_sound (h false) g)

def outerBox (j : ℕ) (s c : Bool) (x : ℚ) :=
  let p := phaseCell (x/2)
  let z := realScale (outsideBox j s c x) (mulB B p p)
  if s=c then z else cmI z

lemma outer_ok (j : ℕ) (s c : Bool) (x : ℚ) (b : -(1/2:ℝ) ≤ x) (u : (x:ℝ) ≤ 3/2) :
    Holds B (outerBox j s c x) (outerTerm (jet j) s c x) := by
  have v : |π*((x/2:ℚ):ℝ)| ≤ 4 := by
    rw [abs_mul,abs_of_pos pi_pos]
    exact (mul_le_mul pi_lt_four.le (show |((x/2:ℚ):ℝ)| ≤ 1 by
      push_cast;rw [abs_le];constructor <;> linarith) (abs_nonneg _) (by norm_num)).trans (by norm_num)
  have p := hmul bpos (phase_ok v) (phase_ok v)
  have q : Holds B (mulB B (phaseCell (x/2)) (phaseCell (x/2))) (phiP x) := by
    rw [←Complex.exp_add] at p
    convert p using 1
    rw [phiP];congr 1;push_cast;ring
  have t := realScale_ok (outside_ok j s c x b u) q
  rw [mul_comm] at t
  unfold outerBox outerTerm parityI
  split_ifs
  · rw [one_mul];exact t
  · exact cmI_ok t

end
end SphericalDesigns.Construction.Stencil
