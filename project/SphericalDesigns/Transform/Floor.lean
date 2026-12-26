import SphericalDesigns.Transform.Middle
import SphericalDesigns.Transform.Weights
import SphericalDesigns.Deficit.Input

/-! The center of each DFT entry is rounded down at scale 10^14.
The certificate equation is integral and the discarded fraction is
charged to the error bound for each entry separately. -/
namespace SphericalDesigns.Construction.Transform
open Real Stencil SphericalDesigns.VerifiedDot
noncomputable section
set_option maxHeartbeats 1500000
set_option maxRecDepth 131072

def Reduced (Y : ℕ) (X : Stream) :=
  ∀ i : Fin 257, raw Y i.val = total (get i.val) X / (512*10^19)
instance (Y : ℕ) (X : Stream) : Decidable (Reduced Y X) := by unfold Reduced;infer_instance

def value (Y : ℕ) (k : ℤ) := scalar Y (k+128).toNat

lemma rounded {X : Stream} {Y : ℕ} (h : Reduced Y X) {k : ℤ} (q : |k| ≤ 128) :
    |mean (get (k+128).toNat) X - value Y k| ≤ 1/10^14 := by
  rw [abs_le] at q
  let j := (k+128).toNat
  have e : raw Y j = total (get j) X/(512*10^19) := h ⟨j, by dsimp [j];omega⟩
  have l : raw Y j * (512*10^19) ≤ total (get j) X := by
    rw [e];exact Int.ediv_mul_le _ (by norm_num)
  have u : total (get j) X < (raw Y j + 1)*(512*10^19) := by
    rw [e];exact Int.lt_ediv_add_one_mul_self _ (by norm_num)
  have p : (raw Y j:ℝ)*(512*10^19) ≤ total (get j) X := by exact_mod_cast l
  have v : (total (get j) X:ℝ) < (raw Y j + 1:ℝ)*(512*10^19) := by exact_mod_cast u
  change |(total (get j) X:ℝ)/(512*10^33)-(raw Y j:ℝ)/10^14| ≤ _
  rw [abs_le]
  constructor <;> linarith only [p,v]

lemma rounded_error {X : Stream} {Y : ℕ} (h : Reduced Y X) {k : ℤ} (q : |k| ≤ 128)
    (p : Pass k (get (k+128).toNat)) {v : ℕ → ℂ} {e : ℝ}
    (u : ∀ j < 512, ‖v j-X.value j‖ ≤ e) :
    |dft v k-value Y k| ≤ e + 31/10^12 := by
  refine (abs_sub_le _ (mean (get (k+128).toNat) X) _).trans ?_
  linarith only [measured p q u,rounded h q]

abbrev Flat := Kind → Bool → ℕ → ℕ
abbrev Wide := Fin 3 → Bool → ℕ

def Transformed (Y : Flat) (X : Data) := ∀ l s, ∀ r < 4, Reduced (Y l s r) (X l s r)
def PolarRows (Y : Wide) (X : Deficit.Data) := ∀ i s, Reduced (Y i s) (X i s)

lemma full {Y : Flat} {X : Data}
    (hm : ∀ s, ∀ r : Fin 4, Reduced (Y .mass s r.val) (X .mass s r.val))
    (hn : ∀ s, ∀ r : Fin 4, Reduced (Y .pulse s r.val) (X .pulse s r.val))
    (hc : ∀ c s, ∀ r : Fin 4, Reduced (Y (.exterior c) s r.val) (X (.exterior c) s r.val))
    (hp : ∀ n s, ∀ r : Fin 4, Reduced (Y (.power n) s r.val) (X (.power n) s r.val)) :
    Transformed Y X := by
  intro l s r u
  cases l with
  | mass => exact hm s ⟨r,u⟩
  | pulse => exact hn s ⟨r,u⟩
  | exterior c => exact hc c s ⟨r,u⟩
  | power n => exact hp n s ⟨r,u⟩

end
end SphericalDesigns.Construction.Transform
