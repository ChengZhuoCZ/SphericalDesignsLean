import SphericalDesigns.Moments.Horizontal

/-! Joining the checked pieces. The extra line at a boundary must
be the full initial line of the following piece. -/
namespace SphericalDesigns.Construction.Moments
open SphericalDesigns.VerifiedDot Enclosure Bessel Transition
set_option maxHeartbeats 1500000
set_option maxRecDepth 24000

def ordinate (r : Fin 4) : ℕ := ![1340,1560,1640,1830] r
def point (r : Fin 4) : ℤ := 1001*(ordinate r:ℤ)
noncomputable def source (r : Fin 4) := Enclosure.vector (304+r.val)
def join (f : ℕ → Lines) (i : ℕ) : Line := f (i/27) (i%27)

variable {r : Fin 4} {f : ℕ → Lines}

structure Pieces (r : Fin 4) (f : ℕ → Lines) : Prop where
  blocks : ∀ k : Fin 80, ∀ j : Fin 27, check (point r) (source r)
    (27*k.val+j.val) (f k.val j.val) (f k.val (j.val+1))
  link : ∀ k : Fin 80, f k.val 27 = f (k.val+1) 0
  last : check (point r) (source r) 2160 (f 80 0) (f 80 1)

lemma Pieces.checks (p : Pieces r f) (i : ℕ) (u : i ≤ 2160) :
    check (point r) (source r) i (join f i) (join f (i+1)) := by
  rcases eq_or_lt_of_le u with h|h
  · subst i; exact p.last
  have e := p.blocks ⟨i/27,by omega⟩ ⟨i%27,by omega⟩
  dsimp only at e
  rw [Nat.div_add_mod] at e
  unfold join
  rw [show f ((i+1)/27) ((i+1)%27) = f (i/27) (i%27+1) from ?_]
  · exact e
  by_cases q : i%27=26
  · rw [show (i+1)/27 = i/27+1 by omega,show (i+1)%27=0 by omega,q]
    exact (p.link ⟨i/27,by omega⟩).symm
  · rw [show (i+1)/27 = i/27 by omega,show (i+1)%27 = i%27+1 by omega]

lemma point_bound (r : Fin 4) : |point r| ≤ 2000000 := by fin_cases r <;> decide +kernel

theorem Pieces.integer (p : Pieces r f) :
    IntegerCheck (point r) (data (source r)) (tab (join f) Line.a)
      (tab (join f) Line.c) (tab (join f) Line.h) :=
  combine (point_bound _) p.checks

noncomputable section
lemma location_eq (r : Fin 4) : location (304+r.val) = ordinate r * 10^6 := by
  fin_cases r <;> decide +kernel

lemma ordinate_eq (r : Fin 4) : (ordinate r:ℝ) = τ r := by
  fin_cases r <;> norm_num [ordinate,τ,Matrix.cons_val]

lemma argument (r : Fin 4) : arg (location (304+r.val)) = τ r := by
  rw [arg,location_eq,←ordinate_eq]
  push_cast;ring

lemma base_eq (r : Fin 4) : base (point r) = B*(τ r:ℝ) := by
  rw [base,point,←ordinate_eq]
  norm_num [B,inflation]
  ring

lemma correct_input (r : Fin 4) : Input (base (point r)) (readZ (data (source r))) := by
  have bound : 0 ≤ base (point r) ∧ base (point r) ≤ B*(τ (g2 3):ℝ) := by
    rw [base_eq,show τ (g2 3) = 1830 by decide +kernel]
    fin_cases r <;> norm_num [B,inflation,τ,Matrix.cons_val]
  refine ⟨bound.1,bound.2,?_⟩
  intro i hi
  have e := values (show 304+r.val < 320 by omega) (show i ≤ 2400 by omega)
  rw [base_eq,trueJ,jv_B]
  rw [argument] at e
  exact e

theorem Pieces.model (p : Pieces r f) :
    Model (B*(τ r:ℝ)) (readZ (data (source r))) (read (tab (join f) Line.a))
      (read (tab (join f) Line.c)) (read (tab (join f) Line.h)) := by
  rw [←base_eq]
  exact p.integer.model (correct_input r)

end
end SphericalDesigns.Construction.Moments
