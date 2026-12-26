import SphericalDesigns.Arc.Limits
import SphericalDesigns.Arc.Cells

/-! Integer tests for offset and half-width. The squared bounds are
multiplied by 4 (10¹² M)², with M the specified or least possible mass. -/
namespace SphericalDesigns.Construction.Arc
open Transition.Geom (Raw)

def rawMin (b : Raw) : ℤ := max 0 (max b.xl (-b.xu))
def denom (i : Fin 26) (d : ℕ) := if d < 21 then Counts.fixed i d else (limits d).lo

def vertTest (c : Limits) (b : Raw) (M : ℤ) :=
    4*(M*(c.sl:ℤ))^2 ≤ (10^12*M)^2 + 8*10^18*M*b.yl - 4*(10^6*b.mx)^2 ∧
    (10^12*M)^2 + 8*10^18*M*b.yu - 4*(10^6*rawMin b)^2 ≤ 4*(M*(c.su:ℤ))^2

def rawTest (i : Fin 26) (d : ℕ) :=
  let c := limits d
  let M := denom i d
  let b := sourceBox i d
  (d < 21 → c.lo ≤ M ∧ M ≤ c.hi) ∧
  c.zl*M ≤ 10^6*b.xl ∧ 10^6*b.xu ≤ c.zu*M ∧
  (d = 0 → c.sl = 0) ∧ (d ≠ 0 → vertTest c b M)
instance (i : Fin 26) (d : ℕ) : Decidable (rawTest i d) := by
  unfold rawTest vertTest;infer_instance

def block (k : ℕ) := ∀ r : Fin 16, ∀ i : Fin 26, i.val < 25 → rawTest i (k+r.val)
instance (k : ℕ) : Decidable (block k) := by unfold block;infer_instance

set_option maxRecDepth 65536
set_option maxHeartbeats 0
private theorem portion0 : block 0 := by decide +kernel
private theorem portion1 : block 16 := by decide +kernel
private theorem portion2 : block 32 := by decide +kernel
private theorem portion3 : block 48 := by decide +kernel
private theorem portion4 : block 64 := by decide +kernel
private theorem portion5 : block 80 := by decide +kernel
private theorem portion6 : block 96 := by decide +kernel
private theorem portion7 : block 112 := by decide +kernel
private theorem portion8 : block 128 := by decide +kernel
private theorem portion9 : block 144 := by decide +kernel
private theorem portion10 : block 160 := by decide +kernel
private theorem portion11 : block 176 := by decide +kernel
private theorem portion12 : block 192 := by decide +kernel
private theorem portion13 : block 208 := by decide +kernel
private theorem portion14 : block 224 := by decide +kernel
private theorem portion15 : block 240 := by decide +kernel
private theorem portion16 : block 256 := by decide +kernel
private theorem portion17 : block 272 := by decide +kernel
private theorem portion18 : block 288 := by decide +kernel

theorem every_raw {d : ℕ} (hd : d < 304) {i : Fin 26} (hi : i.val < 25) : rawTest i d := by
  by_cases h : d < 16
  · have l : 0 ≤ d := by omega
    simpa only [Nat.add_sub_of_le l] using portion0 ⟨d-0, by omega⟩ i hi
  by_cases h : d < 32
  · have l : 16 ≤ d := by omega
    simpa only [Nat.add_sub_of_le l] using portion1 ⟨d-16, by omega⟩ i hi
  by_cases h : d < 48
  · have l : 32 ≤ d := by omega
    simpa only [Nat.add_sub_of_le l] using portion2 ⟨d-32, by omega⟩ i hi
  by_cases h : d < 64
  · have l : 48 ≤ d := by omega
    simpa only [Nat.add_sub_of_le l] using portion3 ⟨d-48, by omega⟩ i hi
  by_cases h : d < 80
  · have l : 64 ≤ d := by omega
    simpa only [Nat.add_sub_of_le l] using portion4 ⟨d-64, by omega⟩ i hi
  by_cases h : d < 96
  · have l : 80 ≤ d := by omega
    simpa only [Nat.add_sub_of_le l] using portion5 ⟨d-80, by omega⟩ i hi
  by_cases h : d < 112
  · have l : 96 ≤ d := by omega
    simpa only [Nat.add_sub_of_le l] using portion6 ⟨d-96, by omega⟩ i hi
  by_cases h : d < 128
  · have l : 112 ≤ d := by omega
    simpa only [Nat.add_sub_of_le l] using portion7 ⟨d-112, by omega⟩ i hi
  by_cases h : d < 144
  · have l : 128 ≤ d := by omega
    simpa only [Nat.add_sub_of_le l] using portion8 ⟨d-128, by omega⟩ i hi
  by_cases h : d < 160
  · have l : 144 ≤ d := by omega
    simpa only [Nat.add_sub_of_le l] using portion9 ⟨d-144, by omega⟩ i hi
  by_cases h : d < 176
  · have l : 160 ≤ d := by omega
    simpa only [Nat.add_sub_of_le l] using portion10 ⟨d-160, by omega⟩ i hi
  by_cases h : d < 192
  · have l : 176 ≤ d := by omega
    simpa only [Nat.add_sub_of_le l] using portion11 ⟨d-176, by omega⟩ i hi
  by_cases h : d < 208
  · have l : 192 ≤ d := by omega
    simpa only [Nat.add_sub_of_le l] using portion12 ⟨d-192, by omega⟩ i hi
  by_cases h : d < 224
  · have l : 208 ≤ d := by omega
    simpa only [Nat.add_sub_of_le l] using portion13 ⟨d-208, by omega⟩ i hi
  by_cases h : d < 240
  · have l : 224 ≤ d := by omega
    simpa only [Nat.add_sub_of_le l] using portion14 ⟨d-224, by omega⟩ i hi
  by_cases h : d < 256
  · have l : 240 ≤ d := by omega
    simpa only [Nat.add_sub_of_le l] using portion15 ⟨d-240, by omega⟩ i hi
  by_cases h : d < 272
  · have l : 256 ≤ d := by omega
    simpa only [Nat.add_sub_of_le l] using portion16 ⟨d-256, by omega⟩ i hi
  by_cases h : d < 288
  · have l : 272 ≤ d := by omega
    simpa only [Nat.add_sub_of_le l] using portion17 ⟨d-272, by omega⟩ i hi
  have l : 288 ≤ d := by omega
  simpa only [Nat.add_sub_of_le l] using portion18 ⟨d-288, by omega⟩ i hi
end SphericalDesigns.Construction.Arc

