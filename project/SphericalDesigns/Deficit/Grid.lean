import SphericalDesigns.Deficit.Zone
import SphericalDesigns.Stencil.Input

namespace SphericalDesigns.Construction.Deficit
open Real BoxFFT SphereCert.Support Bridge
open PolarSinc (smoothG pairG merPart)
open Complex (I)
noncomputable section
set_option maxHeartbeats 1400000
set_option maxRecDepth 65536
variable {L n : ℕ} {i : Fin 26}

lemma arg {j : ℤ} (hj : |j| ≤ 537) : |(pt j:ℝ)| ≤ 21/20 := by
  have z : |(j:ℝ)| ≤ 537 := by exact_mod_cast hj
  unfold pt
  rw [Rat.cast_div,Rat.cast_intCast,Rat.cast_ofNat,abs_div,abs_of_pos (by norm_num : (0:ℝ)<512)]
  linarith

def smoothBox (q : Fin 3) (j : ℤ) :=
  let a := phaseCell (3*pt j/4)
  iScale (polarPart q j) (mulB B a a)

lemma smooth_ok (g : Counts.Grid L n i) (big : 1000 ≤ L) (hi : i.val < 25)
    {j : ℤ} (hj : |j| ≤ 537) :
    Holds B (smoothBox (zone i) j) (smoothG L (Bridge.quarter L n) (ratio L n) ((pt j:ℝ):ℂ)) := by
  have v : |π*((3*pt j/4:ℚ):ℝ)| ≤ 4 := by
    push_cast
    rw [abs_mul,abs_div,abs_mul,abs_of_pos pi_pos,abs_of_pos (by norm_num : (0:ℝ)<3),
      abs_of_pos (by norm_num : (0:ℝ)<4)]
    exact (mul_le_mul pi_lt_four.le (show 3* |(pt j:ℝ)|/4 ≤ 1 by linarith only [arg hj])
      (by positivity) (by norm_num)).trans (by norm_num)
  have h := hmul bpos (phase_ok v) (phase_ok v)
  rw [←Complex.exp_add,show -((π*((3*pt j/4:ℚ):ℝ):ℝ):ℂ)*I +
      -((π*((3*pt j/4:ℚ):ℝ):ℝ):ℂ)*I =
      -3*I*(π:ℂ)*((pt j:ℝ):ℂ)/2 by push_cast;ring] at h
  rw [smooth g big]
  convert iScale_ok (part_ok g big hi hj) h using 1
  ring

def merBox (q : Fin 3) (s : Bool) (j : ℤ) :=
  let u := times (interval q) (rq (pt j))
  if s then times (divPos u 2) (sincCell (divPos u 2)) else twiceCos u

lemma mer_ok (g : Counts.Grid L n i) (hi : i.val < 25) (s : Bool) (j : ℤ) :
    (merBox (zone i) s j).Holds B (tc s (ratio L n*pt j/2)) := by
  have u := mulOut_sound bpos (zone_ok g hi) (rq_sound (pt j))
  cases s
  · exact tc_ok u
  · have q := divPos_sound (by decide : 0 < (2:ℤ)) u
    rw [Int.cast_ofNat] at q
    have e (x : ℝ) : x*sinc x = sin x := by
      by_cases y : x = 0
      · simp [y]
      rw [sinc_of_ne_zero y,mul_div_cancel₀ _ y]
    have p := mulOut_sound bpos q (sinc_ok q)
    rw [e] at p
    exact p

def bare (L n : ℕ) (s : Bool) (x : ℝ) :=
  let a := ratio L n
  let F := smoothG L (Bridge.quarter L n) a
  Latitude.Kernel.basePref s * ((tc s (a*x/2):ℂ)*F ((x-1:ℝ):ℂ) -
    (tc s (a*(x-1)/2):ℂ)*F (x:ℂ))

lemma pair (g : Counts.Grid L n i) (s : Bool) (x : ℝ) :
    request (ratio L n) (smoothRequest L n) s x =
      ((1/sin (ratio L n/2):ℝ):ℂ)*bare L n s x := by
  rw [←real_pair g]
  cases s <;> simp only [pairG,bare,merPart,tc,Latitude.Kernel.basePref,Bool.false_eq_true,
    ite_true,ite_false] <;> push_cast <;> ring

def localBox (q : Fin 3) (s : Bool) (j : ℤ) :=
  Stencil.scalePref s (addB (realScale (merBox q s j) (smoothBox q (j-512)))
    (cmneg (realScale (merBox q s (j-512)) (smoothBox q j))))

lemma minus (j : ℤ) : (pt (j-512):ℝ) = (pt j:ℝ)-1 := by
  unfold pt; push_cast;ring

lemma local_ok (g : Counts.Grid L n i) (big : 1000 ≤ L) (hi : i.val < 25)
    (s : Bool) {j : ℤ} (l : -25 ≤ j) (u : j ≤ 537) :
    Holds B (localBox (zone i) s j) (bare L n s (pt j)) := by
  have h := smooth_ok g big hi (j:=j-512) (by rw [abs_le];omega)
  have p := mer_ok g hi s (j-512)
  rw [minus] at h p
  dsimp only [bare]
  rw [sub_eq_add_neg (_ * _ : ℂ)]
  exact Stencil.scalePref_ok s (hadd (realScale_ok (mer_ok g hi s j) h)
    (cmneg_ok (realScale_ok p (smooth_ok g big hi (by rw [abs_le];omega)))))

end
end SphericalDesigns.Construction.Deficit
