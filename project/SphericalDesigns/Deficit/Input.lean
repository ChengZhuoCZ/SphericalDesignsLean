import SphericalDesigns.Deficit.Grid
import SphericalDesigns.Stencil.Data

namespace SphericalDesigns.Construction.Deficit
open Real BoxFFT SphereCert.Support Bridge
noncomputable section
set_option maxHeartbeats 1400000
set_option maxRecDepth 65536
variable {L n : ℕ} {i : Fin 26}

def index (j : ℕ) : ℤ := if j < 256 then j else (j:ℤ)-512

lemma range_index {j : ℕ} (u : j < 512) : -256 ≤ index j ∧ index j ≤ 255 := by
  unfold index;split <;> omega
lemma at_grid (j : ℕ) : Stencil.grid j = pt (index j) := by
  unfold Stencil.grid centered pt index
  split_ifs <;> first | omega | push_cast;ring

def raw (L n : ℕ) (s : Bool) := Latitude.Kernel.Operator.blendF (bare L n s)
lemma simplified (g : Counts.Grid L n i) (s : Bool) {x : ℝ}
    (h : x ∈ Set.Icc (-(1/2):ℝ) (1/2)) :
    symbol (polarFn L n) x s = ((1/sin (ratio L n/2):ℝ):ℂ)*raw L n s x := by
  rw [polar_eq g s h,symbol,raw,Latitude.Kernel.Operator.blendF,Latitude.Kernel.Operator.blendF,
    pair g,pair g]
  ring

def sampleBox (q : Fin 3) (s : Bool) (j : ℕ) :=
  Stencil.combine (pt (index j)) (localBox q s (index j)) (localBox q s (index j + 512))

lemma sample_ok (g : Counts.Grid L n i) (big : 1000 ≤ L) (hi : i.val < 25)
    (s : Bool) {j : ℕ} (u : j < 512) :
    Holds B (sampleBox (zone i) s j) (raw L n s (Stencil.grid j)) := by
  rw [at_grid]
  obtain ⟨v,w⟩ := range_index u
  apply Stencil.combine_ok
  · intro h
    have p : (-26:ℝ) < index j := by unfold pt at h;push_cast at h; linarith
    have q : -26 < index j := by exact_mod_cast p
    exact local_ok g big hi s (by omega) (by omega)
  · intro h
    have p : (index j:ℝ) < 26 := by unfold pt at h;push_cast at h;linarith
    have q : index j < 26 := by exact_mod_cast p
    have e : (pt (index j+512):ℝ) = (pt (index j):ℝ)+1 := by unfold pt;push_cast;ring
    rw [←e]
    exact local_ok g big hi s (by omega) (by omega)

abbrev Data := Fin 3 → Bool → Stencil.Stream
def Checked (F : Data) (j : ℕ) := ∀ q s,
    Stencil.close (10^16) j (sampleBox q s j) (F q s) = true
instance (F : Data) (j : ℕ) : Decidable (Checked F j) := by unfold Checked;infer_instance
def Span (F : Data) (b k : ℕ) := ∀ j < k, Checked F (b+j)

lemma span {F : Data} {b k : ℕ} (h : ∀ j : Fin k, Checked F (b+j.val)) : Span F b k :=
  fun j hj => h ⟨j,hj⟩
lemma append {F : Data} {b m n : ℕ} (h : Span F b m) (g : Span F (b+m) n) :
    Span F b (m+n) := by
  intro j hj
  by_cases u : j < m
  · exact h j u
  rw [show b+j=b+m+(j-m) by omega]
  exact g (j-m) (by omega)

theorem data_ok (g : Counts.Grid L n i) (big : 1000 ≤ L) (hi : i.val < 25)
    {F : Data} (h : Span F 0 512) (s : Bool) {j : ℕ} (hj : j < 512) :
    ‖raw L n s (Stencil.grid j) - (F (zone i) s).value j‖ ≤ 2/10^4 := by
  have a := h j hj (zone i) s
  rw [zero_add] at a
  exact (Stencil.near (sample_ok g big hi s hj) a).trans (by norm_num)

end
end SphericalDesigns.Construction.Deficit
