import SphericalDesigns.Triangle.Check

/-! Cover the physical orders by adjacent half-open intervals of
zero-based indices. Two parity subspaces need separate certificates,
except in a one-order interval. -/
namespace SphericalDesigns.Construction.Triangle
open Bessel Low Gram Arc
noncomputable section
set_option maxHeartbeats 1300000
set_option maxRecDepth 24576

def Meets (m : ℕ) : Prop :=
  let r := index (m+1)
  ∃ l u ρ, l ≤ m ∧ m ≤ u ∧ Endpoint r l u ρ (active m (degree r)) l ∧
    Endpoint r l u ρ (active m (degree r)) u

def Interval (l u : ℕ) := ∀ m, l ≤ m → m < u → Meets m

def Ends (S : Spec) (s : ℕ) : Prop :=
  ∃ X Y, Verified S X s (S.a-1) ∧ Verified S Y s (S.h-1)

def Region (S : Spec) : Prop :=
  0 < S.a ∧ S.a ≤ S.h ∧ ∀ i : Fin (S.h+1-S.a), index (S.a+i.val) = S.r
instance (S : Spec) : Decidable (Region S) := by unfold Region;infer_instance

variable {l m u s : ℕ} {S : Spec}

lemma form_ident (h : Region S) (k) :
    S.form k = comparisonMatrix S.r (S.a-1) (S.h-1) S.tuning k := by
  have p := h.1
  have q := h.2.1
  rw [Spec.form,comparisonMatrix,show S.a-1+1=S.a by omega,show S.h-1+1=S.h by omega]

theorem Ends.meets (e : Ends S s) (h : Region S) (a : S.a-1 ≤ m) (b : m < S.h)
    (c : s ≤ m) (t : m%2=s%2) : Meets m := by
  obtain ⟨X,Y,p,q⟩ := e
  obtain ⟨z,v,r⟩ := h
  have w : index (m+1) = S.r := by
    have d := r ⟨m+1-S.a,by omega⟩
    dsimp only at d
    rwa [show S.a+(m+1-S.a)=m+1 by omega] at d
  dsimp only [Meets]
  rw [w]
  refine ⟨S.a-1,S.h-1,S.tuning,a,by omega,?_,?_⟩
  · unfold Endpoint
    rw [←form_ident ⟨z,v,r⟩]
    exact p.adequate c t
  · unfold Endpoint
    rw [←form_ident ⟨z,v,r⟩]
    exact q.adequate c t

theorem cover (h : Region S) (a : Ends S (S.a-1)) (b : S.a < S.h → Ends S S.a) :
    Interval (S.a-1) S.h := by
  intro m x y
  have u := h.1
  by_cases p : m%2=(S.a-1)%2
  · exact a.meets h x y x p
  · exact (b (by omega)).meets h x y (by omega) (by omega)

lemma Interval.trans (a : Interval l m) (b : Interval m u) : Interval l u := by
  intro i x y
  rcases lt_or_ge i m with h|h
  · exact a i x h
  · exact b i h y

theorem conclude (h : Interval 0 309) : Matrices :=
  fun m u => h m (Nat.zero_le _) (by omega)

end
end SphericalDesigns.Construction.Triangle
