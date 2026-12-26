import SphericalDesigns.Multipliers.Real
import SphericalDesigns.Stencil.Samples

/-! Verification of the 25 tables. Each scalar has common denominator
10^11. The same entry is used for all integer L and n in its grid cell. -/
namespace SphericalDesigns.Construction.Multipliers
open Real Finset BoxFFT SphereCert.Support Stencil Transform Bridge
noncomputable section
set_option maxHeartbeats 1500000
set_option maxRecDepth 65536

abbrev Table := Family → Bool → Line
abbrev AbsData := Fin 26 → Family → Bool → Four

def Ok (i : Fin 26) (T : Table) (U : AbsData) (l : Family) :=
  ∀ s, feasible (param i l) l (data i l s) (U i l s) (T l s)
instance (i : Fin 26) (T : Table) (U : AbsData) (l : Family) :
    Decidable (Ok i T U l) := by unfold Ok;infer_instance

def Pass (i : Fin 26) (T : Table) (U : AbsData) :=
  Ok i T U none ∧ Ok i T U (some .mass) ∧ Ok i T U (some .pulse) ∧
  (∀ c, Ok i T U (some (.exterior c))) ∧ (∀ k, Ok i T U (some (.power k)))
instance (i : Fin 26) (T : Table) (U : AbsData) :
    Decidable (Pass i T U) := by unfold Pass;infer_instance

variable {L n : ℕ} {i : Fin 26} {k : ℤ} {T : Table} {U : AbsData}

lemma Pass.elim (h : Pass i T U) (l : Family) : Ok i T U l := by
  rcases h with ⟨a,b,c,d,e⟩
  rcases l with _|m
  · exact a
  cases m with
  | exterior v => exact d v
  | power v => exact e v
  | mass => exact b
  | pulse => exact c

def Accuracy (L n : ℕ) (T : Table) :=
  ∀ (l : Family) (s : Bool) (k : ℤ), |k| ≤ 128 →
    |c L n l s k - (T l s).center (k+128).toNat| ≤ (T l s).rad (k+128).toNat

theorem accurate (g : Counts.Grid L n i) (big : 1000 ≤ L) (hi : i.val < 25)
    (h : Pass i T U) : Accuracy L n T := by
  intro l s k hk
  refine inclusion (param_ok g l) (h.elim l s) (by rw [abs_le] at hk; omega) ?_
  change |c L n l s k - acc L n i l s k| ≤ _
  cases l with
  | none => exact polar_acc g big hi s hk
  | some m => exact ordinary_acc g Stencil.samples_checked m s hk

end
end SphericalDesigns.Construction.Multipliers
