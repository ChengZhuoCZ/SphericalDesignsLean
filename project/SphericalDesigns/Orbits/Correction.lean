import SphericalDesigns.Orbits.Cube

/-! Validation of the moment system on a rectangular box. The Jacobian
appears only multiplied by the supplied correction columns. -/
namespace SphericalDesigns.Orbits
open Finset
noncomputable section
set_option maxHeartbeats 1200000

variable {n d t b : ℕ} {sym : Bool} {K : Fin n → Kind} {x : Fin n → Position}
  {ε T : ℝ} {Z V : Fin n → Fin d → ℝ}

def Room (sym : Bool) (l : Kind) (x : Position) (ε : ℝ) : Prop :=
  |x.z| + ε < 1 ∧ (l.equator = true → x.z = 0) ∧
  (sym = true → l.equator = false → ε < x.z) ∧
  (if l.free then |x.v| + ε < 1 else |x.v| = 1)

def separate (x : Fin n → Position) (ε : ℝ) : Prop :=
  ∀ i j, i ≠ j → 2*ε < |(x i).z-(x j).z| ∨ 2*ε < |(x i).v-(x j).v|

structure Small (K : Fin n → Kind) (Z V : Fin n → Fin d → ℝ) (ε : ℝ) : Prop where
  z : ∀ i j, |Z i j| * d ≤ ε
  v : ∀ i j, |V i j| * d ≤ ε
  pin : ∀ i j, (K i).equator = true → Z i j = 0
  wall : ∀ i j, (K i).free = false → V i j = 0

lemma Small.valid (h : Small K Z V ε) (ep : 0 ≤ ε) (box : ∀ i, Room sym (K i) (x i) ε)
    {y : Fin d → ℝ} (hy : y ∈ cube d) (i : Fin n) : Valid sym (K i) (move x Z V y i) := by
  obtain ⟨a,c,f,w⟩ := box i
  have dz := lin_bound hy ep (h.z i)
  have dv := lin_bound hy ep (h.v i)
  constructor
  · exact (abs_add_le ..).trans_lt ((add_le_add le_rfl dz).trans_lt a)
  · intro pin
    simp [move,shift,c pin,lin,fun j => h.pin i j pin]
  · intro s e
    change 0 < (x i).z+lin (Z i) y
    linarith only [f s e,(abs_le.mp dz).1]
  · change ValidArc (K i).free ((x i).v+lin (V i) y)
    cases e : (K i).free
    · simp only [e,Bool.false_eq_true,if_false] at w
      simpa [ValidArc,lin,fun j => h.wall i j e] using w
    · rw [e,if_pos rfl] at w
      exact (abs_add_le ..).trans_lt ((add_le_add le_rfl dv).trans_lt w)

lemma Small.unique (h : Small K Z V ε) (ep : 0 ≤ ε) (sep : separate x ε)
    {y : Fin d → ℝ} (hy : y ∈ cube d) :
    ∀ i j, (move x Z V y i).z = (move x Z V y j).z →
      (move x Z V y i).v = (move x Z V y j).v → i = j := by
  intro i j a b
  dsimp only [move,shift] at a b
  by_contra ne
  rcases sep i j ne with z|v
  · rw [show (x i).z-(x j).z = lin (Z j) y - lin (Z i) y by linarith only [a]] at z
    linarith only [z,abs_sub (lin (Z j) y) (lin (Z i) y),lin_bound hy ep (h.z i),lin_bound hy ep (h.z j)]
  · rw [show (x i).v-(x j).v = lin (V j) y - lin (V i) y by linarith only [b]] at v
    linarith only [v,abs_sub (lin (V j) y) (lin (V i) y),lin_bound hy ep (h.v i),lin_bound hy ep (h.v j)]

lemma Room.bounds {l : Kind} {x : Position} (h : Room sym l x ε) (ep : 0 ≤ ε) :
    |x.z| ≤ 1 ∧ |x.v| ≤ 1 := by
  obtain ⟨a,_,_,b⟩ := h
  refine ⟨by linarith,?_⟩
  split at b <;> linarith

def product (b : ℕ) (sym : Bool) (K : Fin n → Kind) (x : Fin n → Position)
    (Z V : Fin n → Fin d → ℝ) (r k : ℕ) (j : Fin d) : ℝ :=
  ((k:ℝ)+1) * ∑ i, ((K i).size b sym:ℝ) *
    (slopeZ b r k (x i) * Z i j + slopeV b r k (x i) * V i j)

def majorant (t b r k : ℕ) : ℕ := (k+1)*(t+1)^2*(2^k*5^(b*r)*5^r)

lemma equation_sub (t b : ℕ) (sym : Bool) (K : Fin n → Kind) (x : Fin n → Position)
    (Z V : Fin n → Fin d → ℝ) (r k : ℕ) (y : Fin d → ℝ) :
    equation t b sym K (move x Z V y) r k - equation t b sym K x r k -
      lin (product b sym K x Z V r k) y =
    ((k:ℝ)+1)*(∑ i, ((K i).size b sym:ℝ) *
      (term b r k (move x Z V y i) - term b r k (x i) -
        (slopeZ b r k (x i)*lin (Z i) y + slopeV b r k (x i)*lin (V i) y))) := by
  have e : lin (product b sym K x Z V r k) y =
      ((k:ℝ)+1)*∑ i, ((K i).size b sym:ℝ) *
        (slopeZ b r k (x i)*lin (Z i) y + slopeV b r k (x i)*lin (V i) y) := by
    unfold lin product
    simp only [mul_assoc,sum_mul,← mul_sum]
    rw [sum_comm]
    apply congrArg (fun w : ℝ => ((k:ℝ)+1)*w)
    apply sum_congr rfl
    intro i _
    simp only [mul_sum,← sum_add_distrib]
    apply sum_congr rfl
    intro j _
    ring
  rw [e]
  simp only [equation,mul_sub,sum_sub_distrib]
  ring

lemma equation_bound (card : count b sym K = (t+1)^2) (s : Small K Z V ε)
    (ep : 0 < ε) (eu : ε ≤ 1) (box : ∀ i, Room sym (K i) (x i) ε)
    (r k : ℕ) {y : Fin d → ℝ} (hy : y ∈ cube d) :
    |equation t b sym K (move x Z V y) r k - equation t b sym K x r k -
      lin (product b sym K x Z V r k) y| ≤ ε^2 * majorant t b r k := by
  let H : ℝ := ε^2*(2^k*5^(b*r)*5^r)
  let w (i : Fin n) : ℝ := ((K i).size b sym:ℝ)
  have W : ∑ i, w i ≤ ((t:ℝ)+1)^2 := by
    dsimp only [w]
    exact_mod_cast (show ∑ i, (K i).size b sym ≤ (t+1)^2 by unfold count at card; omega)
  rw [equation_sub,abs_mul,abs_of_nonneg (by positivity : (0:ℝ) ≤ k+1)]
  apply le_trans (mul_le_mul_of_nonneg_left (abs_sum_le_sum_abs ..) (by positivity))
  apply le_trans (b:=((k:ℝ)+1)*∑ i, w i*H)
  · apply mul_le_mul_of_nonneg_left _ (by positivity)
    apply sum_le_sum
    intro i _
    rw [abs_mul,abs_of_nonneg (Nat.cast_nonneg _)]
    apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
    obtain ⟨a,c⟩ := (box i).bounds ep.le
    exact term_bound ep eu a c (lin_bound hy ep.le (s.z i)) (lin_bound hy ep.le (s.v i)) b r k
  · rw [← sum_mul]
    have H0 : 0 ≤ H := by unfold H; positivity
    refine (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right W H0)
      (by positivity : (0:ℝ) ≤ k+1)).trans_eq ?_
    dsimp only [H,majorant]
    push_cast
    ring

structure Row where
  r : ℕ
  k : ℕ
  deriving DecidableEq, Repr

def Covers (t b : ℕ) (sym : Bool) (R : Fin d → Row) : Prop :=
  ∀ r k : ℕ, 0 < r+k → 2*b*r+k ≤ t → keep sym k → ∃ i, R i = ⟨r,k⟩

theorem correct (bp : 0 < b) (card : count b sym K = (t+1)^2) (s : Small K Z V ε)
    (ep : 0 < ε) (eu : ε ≤ 1) (tp : 0 < T)
    (box : ∀ i, Room sym (K i) (x i) ε) (sep : separate x ε)
    (R : Fin d → Row) (cov : Covers t b sym R)
    (base : ∀ i, |T * equation t b sym K x (R i).r (R i).k| ≤ 1/4)
    (linear : ∀ i j, |idEntry i j - T*product b sym K x Z V (R i).r (R i).k j| * d ≤ 1/4)
    (quad : ∀ i, T*(ε^2*majorant t b (R i).r (R i).k) ≤ 1/4) :
    HasSquareDesign t := by
  let F := fun i y => equation t b sym K (move x Z V y) (R i).r (R i).k
  let c := fun i => equation t b sym K x (R i).r (R i).k
  let A := fun i => product b sym K x Z V (R i).r (R i).k
  have error (y) (hy : y ∈ cube d) (i : Fin d) :
      T*|F i y - c i - lin (A i) y| ≤ 1/4 :=
    (mul_le_mul_of_nonneg_left (equation_bound card s ep eu box _ _ hy) tp.le).trans (quad i)
  obtain ⟨y,hy,hf⟩ := approximate_zero tp F c A (fun _ => equation_cont ..) base linear error
  apply from_equations bp card (s.valid ep.le box hy) (s.unique ep.le sep hy)
  intro r k p l m
  obtain ⟨j,e⟩ := cov r k p l m
  simpa only [F,e] using hf j

end
end SphericalDesigns.Orbits
