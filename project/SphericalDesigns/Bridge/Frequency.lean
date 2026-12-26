import SphericalDesigns.Bridge.Equation
import SphericalDesigns.LatitudePeriodCharacter
import SphericalDesigns.LatitudeRealEntries

/-! The odd lattice, scaled harmonics and their representatives. -/
namespace SphericalDesigns.Construction.Bridge
open Real Finset Counts SphericalDesigns.Mask.Tail SphericalDesigns.Wind Latitude
open Complex (I)
noncomputable section
set_option maxHeartbeats 1500000

abbrev Cycle (n : ℕ) := ZMod (2*n+1)
abbrev Whole (n : ℕ) := Bool → Cycle n → ℝ
def ratio (L n : ℕ) : ℝ := ((2*n+1:ℕ):ℝ)/L
def index (n : ℕ) (k : ℤ) := (k:ℝ)/((2*n+1:ℕ):ℝ)
def shift (n : ℕ) (k : ℤ) := ⌊index n k + 1/2⌋
def rep (n : ℕ) (k : ℤ) := index n k - shift n k
def χ (n : ℕ) (k : ℤ) (j : Cycle n) : ℂ := ZMod.stdAddChar ((k:Cycle n)*j)
def position (L n : ℕ) (j : ℤ) := mesh L (2*n+1) * ((j:ℝ)+3/4)

variable {n L : ℕ} {i : Fin 26} {k : ℤ}

lemma χ_add (n : ℕ) (k : ℤ) (a b : Cycle n) : χ n k (a+b) = χ n k a * χ n k b := by
  rw [χ,mul_add,AddChar.map_add_eq_mul];rfl

lemma χ_cast (n : ℕ) (k j : ℤ) : χ n k j = Kernel.phase j (index n k) := by
  rw [χ,←Int.cast_mul,ZMod.stdAddChar_coe,Kernel.phase,Kernel.freq,index]
  congr 1
  push_cast
  ring

lemma χ_rep (n : ℕ) (k j : ℤ) : χ n k j = Kernel.phase j (rep n k) := by
  have h : Function.Periodic (Kernel.phase j) 1 := Kernel.phase_period j
  rw [χ_cast,rep,sub_eq_add_neg]
  simpa using (h.zsmul (-shift n k) (index n k)).symm

lemma rep_mem (n : ℕ) (k : ℤ) : rep n k ∈ Set.Icc (-(1/2):ℝ) (1/2) := by
  unfold rep shift
  constructor
  · linarith only [Int.floor_le (index n k + 1/2)]
  · linarith only [Int.lt_floor_add_one (index n k + 1/2)]

lemma freq_eq (L n : ℕ) (k : ℤ) : ratio L n*(rep n k+shift n k) = k/L := by
  rw [rep,sub_add_cancel,ratio,index]
  have p : ((2*n+1:ℕ):ℝ) ≠ 0 := by positivity
  field_simp

lemma params (g : Grid L n i) : 0 < ratio L n ∧ ratio L n ≤ 106/100 ∧
    1 < ratio L n * (1-1/20) ∧ 1/2 < sin (ratio L n/2) := by
  have r : 661/1250 ≤ ratio L n/2 := g.ratios.2.1
  have u : ratio L n ≤ 1060/1000 := g.ratios.2.2
  refine ⟨by linarith,by linarith,by linarith,?_⟩
  have m := Real.sin_le_sin_of_le_of_le_pi_div_two
    (by linarith only [pi_pos] : -(π/2) ≤ 661/1250) (by linarith only [pi_gt_three,u]) r
  exact lt_of_lt_of_le (lt_of_lt_of_le (by norm_num)
    (Transition.Geom.sin_after_cubic (by norm_num : (0:ℝ) ≤ 661/1250))) m

lemma wanted (g : Grid L n i) (hk : k.natAbs ≤ L-1) :
    |ratio L n*(rep n k+shift n k)| ≤ 1 := by
  rw [freq_eq,abs_div,abs_of_pos g.positive,div_le_one g.positive]
  exact_mod_cast (show |k| ≤ (L:ℤ) by rw [abs_le];omega)

lemma step_eq (lp : 0 < (L:ℝ)) (n : ℕ) (k : ℤ) :
    mesh L (2*n+1)*((k:ℝ)/L)/2 = π * index n k := by
  unfold mesh Tperiod index
  field_simp

lemma position_eq (lp : 0 < (L:ℝ)) (n : ℕ) (k j : ℤ) :
    wave (k/L * position L n j) = ψ L n (k/L) 0 * χ n k j := by
  have h : k/L * position L n j = (k/L:ℝ) * centerAt L (2*n+1) 0 + (j:ℝ)*(2*π*index n k) := by
    unfold position centerAt
    rw [Nat.cast_zero]
    linarith only [congrArg (fun x : ℝ => 2*j*x) (step_eq lp n k)]
  rw [h,wave_add,ψ,χ_cast]
  congr 1
  unfold wave Kernel.phase Kernel.freq
  congr 1
  push_cast
  ring

lemma ψ_eq (lp : 0 < (L:ℝ)) (n : ℕ) (k : ℤ) (j : ℕ) :
    ψ L n (k/L) j = ψ L n (k/L) 0 * χ n k j := by
  simpa only [position,Int.cast_natCast,ψ,center_eq] using position_eq lp n k (j:ℤ)

end
end SphericalDesigns.Construction.Bridge

