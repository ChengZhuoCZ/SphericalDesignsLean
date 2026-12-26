import SphericalDesigns.Stencil.Grid

namespace SphericalDesigns.Construction.Stencil
open Real Latitude Kernel BoxFFT SphereCert.Support
noncomputable section
set_option maxHeartbeats 1300000
set_option maxRecDepth 65536

def middle (j : ℕ) (s : Bool) (x : ℚ) (r : ℤ) : Kind → Box
  | .exterior c => outerBox j s c (x+r)
  | .power k => orderBox j s k.val (x+r)
  | .mass => massBox j s x r
  | .pulse => anchorBox j s (x+r)

lemma middle_ok (j : ℕ) (s : Bool) (x : ℚ) (r : ℤ) (hx : |(x:ℝ)| ≤ 1/2)
    (b : -(1/2:ℝ) ≤ (x:ℝ)+r) (u : (x:ℝ)+r ≤ 3/2) (l : Kind) :
    Holds B (middle j s x r l) (inner (jet j) s ((x:ℝ)+r) l) := by
  have a : -(1/2:ℝ) ≤ ((x+r:ℚ):ℝ) := by simpa using b
  have v : ((x+r:ℚ):ℝ) ≤ 3/2 := by simpa using u
  cases l with
  | exterior c => simpa only [Rat.cast_add,Rat.cast_intCast,middle,inner]
      using outer_ok j s c _ a v
  | power k => simpa only [Rat.cast_add,Rat.cast_intCast,middle,inner]
      using order_ok j s k.val _ a v
  | mass => exact mass_ok j s x r hx b u
  | pulse => simpa only [Rat.cast_add,Rat.cast_intCast,middle,inner]
      using anchor_ok j s (x+r)

def combine (x : ℚ) (a b : Box) :=
  if 1/20 ≤ x then a else if x ≤ -(1/20) then b else
    addB (realScale (rq (qblend x)) a) (realScale (rq (1-qblend x)) b)

lemma combine_ok (x : ℚ) {a b : Box} {u v : ℂ}
    (ha : ((-(1/20):ℝ) < x) → Holds B a u)
    (hb : ((x:ℝ) < 1/20) → Holds B b v) :
    Holds B (combine x a b) ((Latitude.blend (x:ℝ):ℂ)*u+((1-Latitude.blend (x:ℝ):ℝ):ℂ)*v) := by
  unfold combine
  split_ifs with p q
  · have h : 1/20 ≤ (x:ℝ) := by simpa using (Rat.cast_le (K:=ℝ)).mpr p
    simpa only [blend_high h,sub_self,Complex.ofReal_one,Complex.ofReal_zero,one_mul,zero_mul,add_zero]
      using ha (by linarith)
  · have h : (x:ℝ) ≤ -(1/20) := by simpa using (Rat.cast_le (K:=ℝ)).mpr q
    simpa only [blend_low h,sub_zero,Complex.ofReal_one,Complex.ofReal_zero,one_mul,zero_mul,zero_add]
      using hb (by linarith)
  · have y := rq_sound (qblend x)
    have z := rq_sound (1-qblend x)
    rw [qblend_eq] at y
    rw [Rat.cast_sub,Rat.cast_one,qblend_eq] at z
    exact hadd (realScale_ok y (ha (by simpa using (Rat.cast_lt (K:=ℝ)).mpr (lt_of_not_ge q))))
      (realScale_ok z (hb (by simpa using (Rat.cast_lt (K:=ℝ)).mpr (lt_of_not_ge p))))

def atPoint (j : ℕ) (s : Bool) (x : ℚ) (l : Kind) :=
  if l = .pulse then anchorBox j s x else
    combine x (middle j s x 0 l) (middle j s x 1 l)

lemma atPoint_ok (j : ℕ) (s : Bool) (x : ℚ) (hx : |(x:ℝ)| ≤ 1/2) (l : Kind) :
    Holds B (atPoint j s x l) (reduced (jet j) s x l) := by
  unfold atPoint reduced
  split
  · exact anchor_ok j s x
  obtain ⟨b,u⟩ := abs_le.mp hx
  apply combine_ok
  · intro _
    simpa only [Int.cast_zero,add_zero] using
      middle_ok j s x 0 hx (by push_cast;linarith) (by push_cast;linarith) l
  · intro _
    simpa only [Int.cast_one] using
      middle_ok j s x 1 hx (by push_cast;linarith) (by push_cast;linarith) l

def grid (j : ℕ) := centered (2*j)
lemma range_grid {j : ℕ} (h : j < 512) : |(grid j:ℝ)| ≤ 1/2 :=
  abs_le.mpr (cent_rng (j:=2*j) (by omega))
lemma on_circle (j : ℕ) :
    ((grid j:ℝ):AddCircle (1:ℝ)) = ((j/512:ℝ):AddCircle (1:ℝ)) := by
  rw [grid,center_point]
  congr 1;push_cast;ring

def input (l : Kind) (s : Bool) (r j : ℕ) := atPoint r s (grid j) l
def sample (l : Kind) (s : Bool) (r j : ℕ) := reduced (jet r) s (grid j) l

theorem input_ok (l : Kind) (s : Bool) (r : ℕ) {j : ℕ} (h : j < 512) :
    Holds B (input l s r j) (sample l s r j) :=
  atPoint_ok r s (grid j) (range_grid h) l

end
end SphericalDesigns.Construction.Stencil
