import SphericalDesigns.Stencil.Cells

namespace SphericalDesigns.Construction.Stencil
open Real Latitude Kernel Characteristic BoxFFT SphereCert.Support
open Complex (I)
noncomputable section
set_option maxHeartbeats 1500000
set_option maxRecDepth 65536

def mixBox (j : ℕ) (s : Bool) (x : ℚ) : ZBox × ZBox :=
  let u := jetBox j s (x-1/2)
  let v := jetBox j s (1/2)
  (divPos (plusB u v) 2,divPos (plusB u (if s then negB v else v)) 2)

lemma mix_ok (j : ℕ) (s : Bool) (x : ℚ) (b : -(1/2:ℝ) ≤ x) (u : (x:ℝ) ≤ 3/2) :
    (mixBox j s x).1.Holds B (mixA (jet j) s x) ∧
    (mixBox j s x).2.Holds B (mixB (jet j) s x) := by
  have h := jet_ok j s (x-1/2) (by push_cast;rw [abs_le];constructor <;> linarith)
  have g := jet_ok j s (1/2) (by norm_num)
  push_cast at h g
  refine ⟨divPos_sound (by decide : 0 < (2:ℤ)) (plusB_sound h g),?_⟩
  cases s
  · exact divPos_sound (by decide : 0 < (2:ℤ)) (plusB_sound h g)
  · exact divPos_sound (by decide : 0 < (2:ℤ)) (plusB_sound h (negB_sound g))

def massBox (j : ℕ) (s : Bool) (x : ℚ) (r : ℤ) :=
  let t := mixBox j s (x+r)
  scalePref s (addB (realScale t.1 (tauCell x (r-1))) (cmneg (realScale t.2 (tauCell x r))))

lemma mass_ok (j : ℕ) (s : Bool) (x : ℚ) (r : ℤ) (hx : |(x:ℝ)| ≤ 1/2)
    (b : -(1/2:ℝ) ≤ (x:ℝ)+r) (u : (x:ℝ)+r ≤ 3/2) :
    Holds B (massBox j s x r) (rounding (jet j) s ((x:ℝ)+r)) := by
  have h := mix_ok j s (x+r) (by simpa using b) (by simpa using u)
  have c : |π*(2*(x:ℝ))| ≤ 4 := by
    rw [abs_mul,abs_mul,abs_of_pos pi_pos,abs_of_pos (by norm_num : (0:ℝ)<2)]
    exact (mul_le_mul pi_lt_four.le (show 2 * |(x:ℝ)| ≤ 1 by linarith) (by positivity)
      (by norm_num)).trans (by norm_num)
  have p := tauCell_ok x (r-1) c
  rw [Rat.cast_add,Rat.cast_intCast] at h
  rw [Int.cast_sub,Int.cast_one,←add_sub_assoc] at p
  rw [rounding,sub_eq_add_neg (_ * _ : ℂ)]
  exact scalePref_ok s (hadd (realScale_ok h.1 p) (cmneg_ok (realScale_ok h.2 (tauCell_ok x r c))))

def empty : Box := ⟨⟨0,0⟩,⟨0,0⟩⟩
lemma empty_ok : Holds B empty 0 := by simp [empty,Holds,ZBox.Holds]

def win (x : ℚ) := max (1-(x/(1/20))^2) 0 ^ 12
def anchorBox (j : ℕ) (s : Bool) (x : ℚ) : Box :=
  if |x| ≤ 1/20 then
    let w := mulOut B (rq (win x)) (jetBox j s (x/2))
    let z := phaseCell (-16*x)
    if s then iScale (intMulB w (-2)) z else realScale w z
  else empty

lemma anchor_ok (j : ℕ) (s : Bool) (x : ℚ) :
    Holds B (anchorBox j s x) (anchor (jet j) s x) := by
  unfold anchorBox
  by_cases z : |x| ≤ 1/20
  · rw [if_pos z]
    have h : |(x:ℝ)| ≤ 1/20 := by simpa using (Rat.cast_le (K:=ℝ)).mpr z
    have p := jet_ok j s (x/2) (by push_cast;rw [abs_le];rw [abs_le] at h;constructor <;> linarith)
    have u := rq_sound (win x)
    have e : (win x:ℝ) = Stencil.window x := by unfold win Stencil.window D;push_cast;rfl
    rw [e] at u
    rw [Rat.cast_div,Rat.cast_ofNat] at p
    have t : |π*((-16*x:ℚ):ℝ)| ≤ 4 := by
      push_cast
      rw [abs_mul,abs_mul,abs_of_pos pi_pos,abs_neg,abs_of_pos (by norm_num : (0:ℝ)<16)]
      exact (mul_le_mul pi_lt_four.le (show 16 * |(x:ℝ)| ≤ 1 by linarith) (by positivity)
        (by norm_num)).trans (by norm_num)
    have r : Holds B (phaseCell (-16*x)) (W (2*π*8) x) := by
      convert phase_ok t using 1
      rw [W];congr 1;push_cast;ring
    have a := mulOut_sound bpos u p
    cases s
    · simp only [Bool.false_eq_true,ite_false,anchor]
      convert realScale_ok a r using 1;push_cast;ring
    · simp only [ite_true,anchor]
      convert iScale_ok (intMulB_sound (-2) a) r using 1;push_cast;ring
  · rw [if_neg z]
    have v : 1/20 ≤ |(x:ℝ)| := by simpa using (Rat.cast_le (K:=ℝ)).mpr (le_of_not_ge z)
    have p : 1-((x:ℝ)/D)^2 ≤ 0 := by
      have b := pow_le_pow_left₀ (by norm_num : 0 ≤ (1/20:ℝ)) v 2
      rw [sq_abs] at b
      unfold D;linarith
    simpa only [anchor,Stencil.window,max_eq_right p,zero_pow (by decide : 12 ≠ 0),Complex.ofReal_zero,
      zero_mul] using empty_ok

end
end SphericalDesigns.Construction.Stencil
