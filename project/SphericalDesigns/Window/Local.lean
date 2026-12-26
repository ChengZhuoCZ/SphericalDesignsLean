import SphericalDesigns.Window.Global
namespace SphericalDesigns.Construction.Window
open Finset Counts Bridge Multipliers SphericalDesigns.Mask.Tail
open Projector (Bank family col)
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
variable {L n j k p : ℕ} {i : Fin 26} {T : Bank} {W : Projector.Limits}
  {r l : ℝ} {v : Field n} {w : Motion.space L n i} {z : Aux n}

open Projector (readNum Near On subtract)
open Forcing (srcSign axis sign firstParam nextParam)
variable {d : ℕ}

lemma local_val (hn : 528 ≤ n) (u : Bool) (k : ℕ) (hd : d < 256) :
    localInput (inputs v w l z) u k d =
      srcSign u k * val v w l z k (reverse (width n k) u d) := by
  have q := width_range n k
  rw [localInput,dif_pos (reverse_lt (by omega) u)];rfl

lemma local_zero (hn : 528 ≤ n) (u : Bool) (hd : d < 256) :
    localInput (inputs v w l z) u 0 d = l*Forcing.disc L n i u d := by
  rw [local_val hn u 0 hd,val,if_pos rfl]
  cases u
  · simp [srcSign,sign,reverse,Forcing.disc]
  · simp only [srcSign,sign,Forcing.expIndex,if_true,pow_one,reverse,
      width,Forcing.disc,show n-1-1-d+1=n-(d+1) by omega];ring

lemma local_power (hn : 528 ≤ n) (u : Bool) (hd : d < 256) (h : 1 ≤ k) (t : k ≤ 15) :
    localInput (inputs v w l z) u k d =
      l*(sign u k*source (X v) (Y v) w ⟨Arc.site n u d,Arc.site_lt (by omega) u⟩ k) := by
  have e : width n k=n := by rw [width,if_neg (by omega),if_neg (by omega)]
  rw [local_val hn u _ hd,e,val,if_neg (by omega),if_neg (by omega),
    dif_pos (reverse_lt (by omega) u),srcSign,Forcing.expIndex,if_neg (by omega),mul_left_comm]
  rfl

lemma local_ext (hn : 528 ≤ n) (u s : Bool) (hd : d < 256) :
    localInput (inputs v w l z) u (col s) d =
      axis u s*z.1 s (atEnd hn u d hd) := by
  rw [local_val hn u _ hd,Forcing.src_ext,show width n (col s)=n+1 by cases s <;> rfl,
    val,if_neg (by cases s <;> decide),if_pos (by cases s <;> decide),
    dif_pos (reverse_lt (by omega) u)]
  cases s <;> rfl

lemma near_scale {x : ℝ} {m r' : ℤ} (a : |10^9*x-m| ≤ (r':ℝ)) (hl : |l| ≤ r) :
    Near l r m r' (l*x) := by
  rw [Near, mul_left_comm,←mul_sub,abs_mul]
  exact mul_le_mul hl a (abs_nonneg _) ((abs_nonneg _).trans hl)

lemma Context.ext_band (a : Context L n i T W p) (u s : Bool)
    (b : Bounded z r) :
    On l r (W.source (col s)) (localInput (inputs v w l z) u (col s)) := by
  intro d hd
  have e := a.mass.2.2.2 s ⟨d,hd⟩
  have t := b.2 s (atEnd a.length u d hd)
  rw [at_end_dist,limit] at t
  rw [Near,local_ext a.length u s hd,e.1,e.2,Int.cast_zero,mul_zero,sub_zero,
    abs_mul,abs_of_pos (by norm_num : (0:ℝ)<10^9),abs_mul,Forcing.axis_abs,one_mul]
  linarith only [t]

theorem Context.within (a : Context L n i T W p) (u : Trial v w)
    (hl : |l| ≤ r) (b : Bounded z r) (side : Bool) :
    Forcing.Within W l r (l*firstParam L n p) (l*nextParam L n)
      (localInput (inputs v w l z) side) := by
  have pr {x : ℝ} (h : |x| ≤ 1) : |l*x| ≤ r := by
    rw [abs_mul]
    exact (mul_le_of_le_one_right (abs_nonneg _) h).trans hl
  refine ⟨hl,pr (a.mass.1.square a.grid),pr (Forcing.nextParam_bound a.grid a.big),?_⟩
  intro k hk d hd
  by_cases m : k=0
  · subst k
    rw [subtract,if_pos rfl,local_zero a.length side hd]
    let x := Forcing.disc L n i side d -
      (firstParam L n p * readNum W.A d + nextParam L n * readNum W.B d)/10^9
    have y : |10^9*x-readNum (W.source 0).mid d| ≤ (readNum (W.source 0).rad d:ℝ) := by
      convert Forcing.prefix_band a.mass a.grid a.big side hd using 2
      unfold x;ring
    convert near_scale y hl using 1
    unfold x;ring
  rw [subtract,if_neg m]
  by_cases t : k ≤ 15
  · rw [local_power a.length side hd (by omega) t]
    exact near_scale (Forcing.near_power a.profiles a.grid a.cell a.length u.cells u.cap hd side
      (by omega) t) hl
  rcases show k = col false ∨ k = col true by simp [col];omega with e | e
  · subst k;exact a.ext_band side false b _ hd
  · subst k;exact a.ext_band side true b _ hd

end
end SphericalDesigns.Construction.Window
