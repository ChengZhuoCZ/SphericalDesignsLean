import SphericalDesigns.Gram.Quotes

/-! The chosen schedule is an integer vector of indices in a directory.
Each such index must reference an independently checked row. -/
namespace SphericalDesigns.Construction.Gram
open Low
set_option maxHeartbeats 1300000
set_option maxRecDepth 24000

def keys (X : ℕ) : Keys := fun d e => (X >>> (32*d+(if e then 16 else 0))) % 65536

structure Selection where
  r : Fin 4
  a : ℕ
  h : ℕ
  x : ℕ
  deriving Inhabited

namespace Selection

def spec (U : Selection) (D : Directory) : Spec :=
  ⟨U.r,U.a,U.h,fun (d,e,i) => (D (keys U.x d e)).tune i⟩

def weights (U : Selection) (D : Directory) := fromKeys D (keys U.x)
def ok (U : Selection) (D : Directory) (N d : ℕ) : Prop :=
  ∀ e : Bool, listed D (keys U.x) N (U.spec D) d e

instance (U : Selection) (D : Directory) (N d : ℕ) : Decidable (U.ok D N d) := by
  unfold ok;infer_instance

def run (U : Selection) (D : Directory) (N lo n : ℕ) : Prop :=
  ∀ j : Fin n, U.ok D N (lo+j.val)

instance (U : Selection) (D : Directory) (N lo n : ℕ) : Decidable (U.run D N lo n) := by
  unfold run;infer_instance

variable {D : Directory} {U : Selection} {lo n m N : ℕ}

lemma append (a : U.run D N lo n) (b : U.run D N (lo+n) m) : U.run D N lo (n+m) := by
  intro j
  by_cases h : j.val < n
  · exact a ⟨j,h⟩
  · have u := b ⟨j.val-n,by omega⟩
    dsimp only at u
    rwa [show lo+n+(j.val-n)=lo+j.val by omega] at u

theorem fit (good : ∀ k < N, (D k).good) (u : U.run D N 0 (endAt U.r)) :
    WeightsFit (U.weights D) (U.spec D) := by
  refine fromKeys_fit good ?_
  intro i hi e
  have a := u ⟨i,hi⟩ e
  rwa [zero_add] at a

end Selection
end SphericalDesigns.Construction.Gram
