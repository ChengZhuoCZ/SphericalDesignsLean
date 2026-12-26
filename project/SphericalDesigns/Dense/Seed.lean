import SphericalDesigns.Dense.Rings
import SphericalDesigns.Counts.Spacing

/-! Labels for the concrete seed with north-south and longitude
reflection symmetry. The missing polygon contributes the empty type. -/
namespace SphericalDesigns.Dense
open Finset Real Polar
open Construction.Latitude.PhysicalMass954.BoxCert (polygonAngle)
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 8192

def Spot.p (g : Spot) := if g.q=13 then 0 else g.q
abbrev Wing (g : Spot) := Fin g.q ⊕ Fin g.p
abbrev Upper (A : Chart) := Σ j : Layer A, Wing (A.atLayer j)
abbrev Node (A : Chart) := Upper A × Bool ⊕ Fin A.mid

variable {g : Spot} {L : ℕ} {A : Chart}

def beam : Wing g → Beam := Sum.elim (fun _ => g.a) (fun _ => g.b)
def azimuth : Wing g → ℝ := Sum.elim (polygonAngle g.q 0) (polygonAngle g.p (1/2))
def level (x : Upper A) := (beam x.2).angle
def mirror (n : Bool) (θ : ℝ) := if n then θ else π-θ
def theta : Node A → ℝ := Sum.elim (fun u => mirror u.2 (level u.1)) (fun _ => π/2)
def phi : Node A → ℝ := Sum.elim (fun u => azimuth u.1.2) (polygonAngle A.mid 0)
def seed (x : Node A) := latlon (theta x) (phi x)

lemma hasB (i : Fin g.p) : g.q ≠ 13 := fun e => by have := i.isLt;simp [Spot.p,e] at this

lemma Placed.live (w : Placed L g) (i : Wing g) : Foot L g.q (beam i) := by
  cases i with
  | inl i => exact w.fst
  | inr i => simpa [beam,Spot.b,hasB i] using w.snd (hasB i)

lemma Placed.qp (w : Placed L g) : 13 ≤ g.q := w.size.elim (fun a => a.ge) (by omega)

lemma Layout.lp (w : Layout A) : 0 < (A.L:ℝ) := by
  have := w.low;exact_mod_cast (by omega : 0 < A.L)

lemma Layout.live (w : Layout A) (x : Upper A) : Foot A.L (A.atLayer x.1).q (beam x.2) :=
  (w.place x.1).live x.2

lemma Layout.level (w : Layout A) (x : Upper A) : 0 < level x ∧ level x < π/2 :=
  (w.live x).range

lemma Layout.north (w : Layout A) (i : Node A) : 0 < theta i ∧ theta i < π := by
  rcases i with ⟨x,b⟩|i
  · obtain ⟨h,u⟩ := w.level x
    cases b <;> simp only [theta,Sum.elim_inl,mirror,Bool.false_eq_true,if_false,if_true] <;>
      constructor <;> linarith only [u,h]
  · change 0 < π/2 ∧ π/2 < π
    constructor <;> linarith only [pi_pos]

lemma Layout.sin (w : Layout A) (i : Node A) : Real.sin (theta i) ≠ 0 :=
  (sin_pos_of_pos_of_lt_pi (w.north i).1 (w.north i).2).ne'

lemma wing_card (g : Spot) : Fintype.card (Wing g) = g.count := by
  simp only [Fintype.card_sum,Fintype.card_fin,Spot.p,Spot.count];split <;> omega

theorem Layout.card (w : Layout A) : Fintype.card (Node A) = A.L^2 := by
  rw [Fintype.card_sum,Fintype.card_prod,Fintype.card_fin,Fintype.card_bool,Fintype.card_sigma]
  simp only [wing_card]
  have h := w.total
  rw [at_sum,mul_comm] at h
  exact h

def Layout.number (w : Layout A) : Fin (A.L^2) ≃ Node A :=
  Fintype.equivOfCardEq (by rw [Fintype.card_fin,w.card])

def pairTotal {M : Type*} [AddCommMonoid M] (g : Spot) (f : ℝ → ℝ → M) :=
  (∑ i : Fin g.q, f g.a.angle (polygonAngle g.q 0 i))+
  (∑ i : Fin g.p, f g.b.angle (polygonAngle g.p (1/2) i))

theorem seed_sum {M : Type*} [AddCommMonoid M] (A : Chart) (f : ℝ → ℝ → M)
    (s : ∀ θ φ, f (π-θ) φ = f θ φ) :
    ∑ x : Node A, f (theta x) (phi x) =
      (∑ j : Layer A, (pairTotal (A.atLayer j) f+pairTotal (A.atLayer j) f)) +
        ∑ i : Fin A.mid, f (π/2) (polygonAngle A.mid 0 i) := by
  rw [Fintype.sum_sum_type,Fintype.sum_prod_type,Fintype.sum_sigma]
  simp only [Fintype.sum_bool,theta,phi,level,mirror,Bool.false_eq_true,if_true,if_false,
    Sum.elim_inl,Sum.elim_inr,s,sum_add_distrib,Fintype.sum_sum_type,pairTotal,beam,azimuth]

end
end SphericalDesigns.Dense
