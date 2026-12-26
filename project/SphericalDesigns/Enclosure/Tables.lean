import SphericalDesigns.Enclosure.Tables.Block00
import SphericalDesigns.Enclosure.Tables.Block01
import SphericalDesigns.Enclosure.Tables.Block02
import SphericalDesigns.Enclosure.Tables.Block03
import SphericalDesigns.Enclosure.Tables.Block04
import SphericalDesigns.Enclosure.Tables.Block05
import SphericalDesigns.Enclosure.Tables.Block06
import SphericalDesigns.Enclosure.Tables.Block07
import SphericalDesigns.Enclosure.Tables.Block08
import SphericalDesigns.Enclosure.Tables.Block09
import SphericalDesigns.Enclosure.Tables.Block10
import SphericalDesigns.Enclosure.Tables.Block11
import SphericalDesigns.Enclosure.Tables.Block12
import SphericalDesigns.Enclosure.Tables.Block13
import SphericalDesigns.Enclosure.Tables.Block14
import SphericalDesigns.Enclosure.Tables.Block15
import SphericalDesigns.Enclosure.Tables.Block16
import SphericalDesigns.Enclosure.Tables.Block17
import SphericalDesigns.Enclosure.Tables.Block18
import SphericalDesigns.Enclosure.Tables.Block19

/-! All 320 Bessel tables, with one error bound for every entry. -/
namespace SphericalDesigns.Construction.Enclosure
noncomputable section
set_option maxRecDepth 32768
set_option maxHeartbeats 3000000

def block : ℕ → ℕ → ℕ
  | 0 => Block00.atIndex
  | 1 => Block01.atIndex
  | 2 => Block02.atIndex
  | 3 => Block03.atIndex
  | 4 => Block04.atIndex
  | 5 => Block05.atIndex
  | 6 => Block06.atIndex
  | 7 => Block07.atIndex
  | 8 => Block08.atIndex
  | 9 => Block09.atIndex
  | 10 => Block10.atIndex
  | 11 => Block11.atIndex
  | 12 => Block12.atIndex
  | 13 => Block13.atIndex
  | 14 => Block14.atIndex
  | 15 => Block15.atIndex
  | 16 => Block16.atIndex
  | 17 => Block17.atIndex
  | 18 => Block18.atIndex
  | 19 => Block19.atIndex
  | _ => fun _ => 0

theorem blocks (j : Fin 20) (i : Fin 16) :
    good (location (16*j.val+i.val)) (block j.val i.val) := by
  fin_cases j
  · exact Block00.verified i
  · exact Block01.verified i
  · exact Block02.verified i
  · exact Block03.verified i
  · exact Block04.verified i
  · exact Block05.verified i
  · exact Block06.verified i
  · exact Block07.verified i
  · exact Block08.verified i
  · exact Block09.verified i
  · exact Block10.verified i
  · exact Block11.verified i
  · exact Block12.verified i
  · exact Block13.verified i
  · exact Block14.verified i
  · exact Block15.verified i
  · exact Block16.verified i
  · exact Block17.verified i
  · exact Block18.verified i
  · exact Block19.verified i

def vector (d : ℕ) := block (d/16) (d%16)

theorem verified {d : ℕ} (hd : d < 320) : good (location d) (vector d) := by
  have h := blocks ⟨d/16,by omega⟩ ⟨d%16,by omega⟩
  dsimp only at h
  rw [Nat.div_add_mod] at h
  exact h

theorem values {d k : ℕ} (hd : d < 320) (hk : k ≤ 2400) :
    |value (data (vector d)) k - Bessel.J k (arg (location d))| ≤ 1/10^80 :=
  good_correct (verified hd) hk

end
end SphericalDesigns.Construction.Enclosure
