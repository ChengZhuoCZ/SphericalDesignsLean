import SphericalDesigns.Window.Local
namespace SphericalDesigns.Construction.Window
open Finset Counts Bridge Multipliers SphericalDesigns.Mask.Tail
open Projector (Bank family col)
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
variable {L n j k p : ℕ} {i : Fin 26} {T : Bank} {W : Projector.Limits}
  {r l : ℝ} {v : Field n} {w : Motion.space L n i} {z : Aux n}

open Projector (State Result)
open Forcing (axis firstParam nextParam)

def anchor (L n : ℕ) (i : Fin 26) (v : Field n) (u : Bool) :=
  actualY L n i (X v) (Y v) (Arc.site n u 0)

def state (T : Bank) (v : Field n) (w : Motion.space L n i) (l : ℝ) (z : Aux n)
    (u : Bool) : State :=
  let x := localInput (inputs v w l z) u
  ⟨x,fun s j => Forcing.remainder T s j x (z.2 u)
    (localOutput L (field v w l z) l u s j),l*anchor L n i v u,z.2 u⟩

lemma outside_eq (hn : 528 ≤ n) (q : Linked v w l z) (u s : Bool) {d : ℕ} (hd : d < 128) :
    localOutput L (field v w l z) l u s d =
      localInput (inputs v w l z) u (col s) (127-d) := by
  rw [localOutput,Forcing.initial,if_neg (by omega),mul_zero,add_zero,
    show (d:ℤ)-128= -((127-d:ℕ):ℤ)-1 by omega,at_end_neg hn u _ (by omega),q.ext,
    local_ext hn u s (by omega)]

lemma model_ok (T : Bank) (hn : 528 ≤ n) (q : Linked v w l z) (u : Bool) :
    Projector.Model T (state T v w l z u) (localOutput L (field v w l z) l u) := by
  refine ⟨fun s d _ => Forcing.remainder_eq T s d _ _ _,fun s d h => outside_eq hn q u s h,?_⟩
  rw [localOutput,Forcing.initial,if_neg (by simp),mul_zero,add_zero,
    show ((128:ℕ):ℤ)-128=0 by norm_num,q.endpt (by omega)]
  simp [state,axis,anchor]

theorem Context.valid (a : Context L n i T W p) (u : Trial v w)
    (hl : |l| ≤ r) (b : Bounded z r) (side : Bool) :
    Projector.Valid l r W (state T v w l z side) := by
  obtain ⟨_,h₁,h₂,x⟩ := a.within u hl b side
  refine ⟨⟨_,_,h₁,h₂,x⟩,?_,?_,b.1 side⟩
  · intro s d hd
    exact Forcing.body_in a.grid a.big a.accuracy a.flip a.mass.1 a.body side s hd
      (a.within u hl b side) (b.1 side) (polar a.grid a.length hl b.1
        (a.coarse u hl b) (a.estimate u hl z) side s hd)
  · have hn := a.length
    have e : levelN n (Arc.site n side 0) = 0 := by
      rw [Arc.site_level (by omega)];simp [levelN]
    exact near_scale (Forcing.endpoint a.grid a.cell u.cells (Arc.site_lt (by omega) side)
      e a.profiles) hl

theorem Context.result (a : Context L n i T W p) (u : Trial v w)
    (hl : |l| ≤ r) (b : Bounded z r) (q : Linked v w l z) (side : Bool)
    (g : Projector.Goal) :
    Result l r i g (Projector.output (state T v w l z side)
      (localOutput L (field v w l z) l side) g) :=
  Projector.conclusion a.placed (model_ok T a.length q side) (a.valid u hl b side) g

theorem Context.control (a : Context L n i T W p) (u : Trial v w)
    (q : Linked v w l z) : Bounded z |l| := by
  refine Window.upper fun r hl hr b => ⟨?_,?_⟩
  · intro side
    have e := (a.result u hl b q side .pulse).strict hl hr rfl
    norm_num [Projector.output,state,Projector.Goal.bound] at e; exact e
  · intro s d
    by_cases h : distance n d.val < 128
    · obtain ⟨side,hs⟩ := end_exists a.length d h
      have e := (a.result u hl b q side (.exterior s ⟨distance n d.val,h⟩)).strict hl hr rfl
      change |localInput (inputs v w l z) side (col s) (distance n d.val)| < _ at e
      rw [local_ext a.length side s (by omega),hs,abs_mul,Forcing.axis_abs,one_mul] at e
      exact e
    have y := a.estimate u hl z
    unfold distance at h
    have t := remote a.grid a.length hl b.1 (a.coarse u hl b) y s d (by omega) (by omega)
    rw [q.ext] at t
    rw [limit_interior s (show 128 ≤ distance n d.val by unfold distance;omega)]
    exact t.trans_lt (by linarith only [hr])

end
end SphericalDesigns.Construction.Window
