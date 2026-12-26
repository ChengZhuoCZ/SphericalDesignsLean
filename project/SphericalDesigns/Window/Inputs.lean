import SphericalDesigns.Window.Bounds
namespace SphericalDesigns.Construction.Window
open Finset Counts Bridge Multipliers SphericalDesigns.Mask.Tail
open Projector (Bank family col)
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
variable {L n j k p : ℕ} {i : Fin 26} {T : Bank} {W : Projector.Limits}
  {r l : ℝ} {v : Field n} {w : Motion.space L n i} {z : Aux n}

def val (v : Field n) (w : Motion.space L n i) (l : ℝ) (z : Aux n) (k j : ℕ) : ℝ :=
  if k=0 then l*discrepancy L n i (j+1)
  else if 16 ≤ k then if h : j < n+1 then z.1 (decide (k=17)) ⟨j,h⟩ else 0
  else if h : j < n then l*source (X v) (Y v) w ⟨j,h⟩ k else 0

def inputs (v : Field n) (w : Motion.space L n i) (l : ℝ) (z : Aux n) : Inputs n :=
  fun k d => val v w l z k d.val
def field (v : Field n) (w : Motion.space L n i) (l : ℝ) (z : Aux n) :=
  l • rhs v w + supplement L n z

lemma part_eval (L : ℕ) (q : Inputs n) (k : ℕ) (s : Bool) (a : Cycle n)
    {m : ℕ} (u : ℕ → ℝ) (h : width n k=m)
    (e : ∀ j, q k j = u j.val) :
    piece L q k s a = ∑ d ∈ range m, column n (coeffs (core L n (family k))) d s a * u d := by
  rw [piece,convolve_eval,←h,←Fin.sum_univ_eq_sum_range]
  exact sum_congr rfl fun j _ => by rw [e]

lemma mass_eq (g : Grid L n i) :
    piece L (inputs v w l z) 0 = l • correction L n i := by
  ext s a
  rw [part_eval L _ _ _ _ (val v w l z 0) (show width n 0=n-1 by rfl) (fun _ => rfl),
    correction, Pi.smul_apply, Pi.smul_apply,smul_eq_mul,convolve_eval]
  let c := coeffs (massFn (ratio L n) (SphericalDesigns.Wind.mesh L (2*n+1)))
  have e := Fin.sum_univ_eq_sum_range (fun d => column n c d s a * discrepancy L n i (d+1)) n
  simp only [rounding]
  change _ = l*(∑ d : Fin n, column n c d.val s a * discrepancy L n i (d.val+1))
  have hn := g.length
  rw [e,show range n=range (n-1+1) by rw [Nat.sub_add_cancel (show 1 ≤ n by omega)],
    sum_range_succ,Nat.sub_add_cancel (by omega),g.ends.2,mul_zero,add_zero,mul_sum]
  apply sum_congr rfl
  intro d _
  change _ * (l*_) = _
  rw [mul_left_comm];rfl

lemma powers_eq (hj : j < 15) :
    piece L (inputs v w l z) (j+1) = l • Bridge.piece (X v) (Y v) w j := by
  ext s a
  have e : family (j+1) = some (.power ⟨j,hj⟩) := by simp [family,hj]
  rw [part_eval L _ _ _ _ (val v w l z (j+1))
    (show width n (j+1) = n by simp [width,show ¬16 ≤ j+1 by omega]) (fun _ => rfl),
    ←Fin.sum_univ_eq_sum_range,e,Bridge.piece,Pi.smul_apply,Pi.smul_apply,smul_eq_mul,
    convolve_eval,mul_sum]
  apply sum_congr rfl
  intro d _
  rw [val,if_neg (by omega),if_neg (by omega),dif_pos d.isLt,mul_left_comm]
  rfl

lemma ext_eq (s : Bool) :
    piece L (inputs v w l z) (col s) =
      convolve n (n+1) (coeffs (exteriorFn (ratio L n) s)) (z.1 s) := by
  ext b a
  have e : family (col s) = some (.exterior s) := by cases s <;> rfl
  rw [part_eval L _ _ _ _ (val v w l z (col s))
    (show width n (col s) = n+1 by cases s <;> rfl) (fun _ => rfl),e,←Fin.sum_univ_eq_sum_range,
      convolve_eval]
  apply sum_congr rfl
  intro d _
  rw [val,if_neg (by cases s <;> decide),if_pos (by cases s <;> decide),dif_pos d.isLt]
  cases s <;> rfl

theorem split_sum (g : Grid L n i) :
    signal L (inputs v w l z) =
      l • correction L n i + l • (∑ j ∈ range 15, Bridge.piece (X v) (Y v) w j) +
        Bridge.transfer L n z.1 := by
  rw [signal,show 18=16+1+1 by rfl,sum_range_succ,sum_range_succ,
    show 16=15+1 by rfl,sum_range_succ']
  rw [mass_eq g, sum_congr rfl (fun j h => powers_eq (v:=v) (w:=w) (l:=l) (z:=z) (mem_range.mp h)),
    ←smul_sum]
  change _ + piece L (inputs v w l z) (col false) + piece L (inputs v w l z) (col true) =
    _ + (convolve _ _ _ _ + convolve _ _ _ _)
  rw [ext_eq,ext_eq];abel

end
end SphericalDesigns.Construction.Window
