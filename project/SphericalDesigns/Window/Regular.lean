import SphericalDesigns.Window.Apply
namespace SphericalDesigns.Construction.Window
open SphericalDesigns.Wind
open Finset Counts Bridge Multipliers SphericalDesigns.Mask.Tail
open Projector (Bank family col)
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
variable {L n j k p : ℕ} {i : Fin 26} {T : Bank} {W : Projector.Limits}
  {r l : ℝ} {v : Field n} {w : Motion.space L n i} {z : Aux n}


theorem Context.regular (a : Context L n i T W p) : Regular L n := by
  intro q b
  obtain ⟨x,hx⟩ := box_nonempty a.cell n
  have u : Trial x (0 : Motion.space L n i) := ⟨hx,by norm_num⟩
  have e : Linked x (0 : Motion.space L n i) 0 q := by
    rw [Linked,zero_smul,zero_smul];exact b
  have r := a.control u e
  rw [abs_zero] at r
  exact r.zero

lemma Context.unit (a : Context L n i T W p) (u : Trial v w) (q : Linked v w 1 z) :
    Bounded z 1 := by simpa only [abs_one] using a.control u q

lemma Context.fine (a : Context L n i T W p) (u : Trial v w) (q : Linked v w 1 z) :
    Fine (inputs v w 1 z) 1 := by
  have b := a.unit u q
  have hl : |(1:ℝ)| ≤ 1 := by norm_num
  have c := a.coarse u hl b
  have e := a.estimate u hl z
  intro k hk d hd hu
  rw [inputs,val]
  split
  · rename_i f
    subst k
    have y : |Counts.discrepancy L n i (d.val+1)| ≤ 1 := (rounded (by omega) (by omega)).1
    norm_num [Forcing.fine]
    exact y
  · split
    · rename_i ht
      rw [dif_pos (by omega)]
      have m := Window.transfer a.grid a.length a.accuracy a.middle hl b.1 c e (decide (k=17))
        ⟨d.val,by omega⟩ hd hu
      rw [q.ext] at m
      have f : Forcing.fine k = 10000 := by
        interval_cases k <;> decide
      rw [f];norm_num at m ⊢;exact m
    · rw [dif_pos (by omega),one_mul,one_mul]
      exact (a.power u (by omega) (by omega) ⟨d.val,by omega⟩).2 hd hu

lemma unit_field (v : Field n) (w : Motion.space L n i) (z : Aux n) (s : Bool) (d : Fin n) :
    output L (rhs v w) z s d = unrounded L n s d + field v w 1 z s d.val := by
  rw [output,field,one_smul];rfl

lemma Context.middle_output (a : Context L n i T W p) (u : Trial v w)
    (q : Linked v w 1 z) (s : Bool) (d : Fin n) (h : 128 ≤ levelN n d.val) :
    |output L (rhs v w) z s d| ≤ if s then 76/10 else 181/10 := by
  have r := a.unit u q
  have hl : |(1:ℝ)| ≤ 1 := by norm_num
  unfold levelN at h
  have y := Window.physical a.grid a.length a.accuracy a.middle hl r.1 (a.coarse u hl r)
    (a.fine u q) (a.estimate u hl z) s d (by omega) (by omega)
  rw [unit_field,unrounded]
  cases s
  · simpa using y
  · obtain ⟨l,t,m⟩ := Forcing.moment_range a.mass.1 a.grid a.big
    have x : (Forcing.um p:ℝ) ≤ 3/2 := by simpa using (Rat.cast_le (K:=ℝ)).mpr a.physical.2.2.2.2.2
    rw [if_pos rfl,if_pos rfl]
    rw [if_pos rfl,one_mul] at y
    refine (abs_add_le ..).trans ?_
    rw [abs_mul,abs_of_nonneg (l.trans t)]
    linarith only [y,x,m,mul_le_of_le_one_right (l.trans t) (Real.abs_cos_le_one
      (centerAt L (2*n+1) d.val/L))]

end
end SphericalDesigns.Construction.Window
