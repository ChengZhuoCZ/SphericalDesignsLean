import SphericalDesigns.Multipliers.Checks.H00
import SphericalDesigns.Multipliers.Checks.H01
import SphericalDesigns.Multipliers.Checks.H02
import SphericalDesigns.Multipliers.Checks.H03
import SphericalDesigns.Multipliers.Checks.H04
import SphericalDesigns.Multipliers.Checks.H05
import SphericalDesigns.Multipliers.Checks.H06
import SphericalDesigns.Multipliers.Checks.H07
import SphericalDesigns.Multipliers.Checks.H08
import SphericalDesigns.Multipliers.Checks.H09
import SphericalDesigns.Multipliers.Checks.H10
import SphericalDesigns.Multipliers.Checks.H11
import SphericalDesigns.Multipliers.Checks.H12
import SphericalDesigns.Multipliers.Checks.H13
import SphericalDesigns.Multipliers.Checks.H14
import SphericalDesigns.Multipliers.Checks.H15
import SphericalDesigns.Multipliers.Checks.H16
import SphericalDesigns.Multipliers.Checks.H17
import SphericalDesigns.Multipliers.Checks.H18
import SphericalDesigns.Multipliers.Checks.H19
import SphericalDesigns.Multipliers.Checks.H20
import SphericalDesigns.Multipliers.Checks.H21
import SphericalDesigns.Multipliers.Checks.H22
import SphericalDesigns.Multipliers.Checks.H23
import SphericalDesigns.Multipliers.Checks.H24

namespace SphericalDesigns.Construction.Multipliers
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

open Stencil

def ledger (i : Fin 26) : Table := match i.val with
  | 0 => H00.table
  | 1 => H01.table
  | 2 => H02.table
  | 3 => H03.table
  | 4 => H04.table
  | 5 => H05.table
  | 6 => H06.table
  | 7 => H07.table
  | 8 => H08.table
  | 9 => H09.table
  | 10 => H10.table
  | 11 => H11.table
  | 12 => H12.table
  | 13 => H13.table
  | 14 => H14.table
  | 15 => H15.table
  | 16 => H16.table
  | 17 => H17.table
  | 18 => H18.table
  | 19 => H19.table
  | 20 => H20.table
  | 21 => H21.table
  | 22 => H22.table
  | 23 => H23.table
  | 24 => H24.table
  | _ => H00.table
theorem all_valid (i : Fin 26) (hi : i.val < 25) : Pass i (ledger i) ub := by
  fin_cases i
  · exact H00.valid
  · exact H01.valid
  · exact H02.valid
  · exact H03.valid
  · exact H04.valid
  · exact H05.valid
  · exact H06.valid
  · exact H07.valid
  · exact H08.valid
  · exact H09.valid
  · exact H10.valid
  · exact H11.valid
  · exact H12.valid
  · exact H13.valid
  · exact H14.valid
  · exact H15.valid
  · exact H16.valid
  · exact H17.valid
  · exact H18.valid
  · exact H19.valid
  · exact H20.valid
  · exact H21.valid
  · exact H22.valid
  · exact H23.valid
  · exact H24.valid
  · exact False.elim (Nat.lt_irrefl 25 hi)
theorem certified {L n : ℕ} {i : Fin 26} (g : Counts.Grid L n i) (big : 1000 ≤ L)
    (hi : i.val < 25) : Accuracy L n (ledger i) := accurate g big hi (all_valid i hi)
end
end SphericalDesigns.Construction.Multipliers
