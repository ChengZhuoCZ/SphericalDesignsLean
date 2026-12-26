import SphericalDesigns.Gram.Samples.Set00
import SphericalDesigns.Gram.Samples.Set01
import SphericalDesigns.Gram.Samples.Set02
import SphericalDesigns.Gram.Samples.Set03
import SphericalDesigns.Gram.Samples.Set04
import SphericalDesigns.Gram.Samples.Set05
import SphericalDesigns.Gram.Samples.Set06
import SphericalDesigns.Gram.Samples.Set07
import SphericalDesigns.Gram.Samples.Set08
import SphericalDesigns.Gram.Samples.Set09
import SphericalDesigns.Gram.Samples.Set10
import SphericalDesigns.Gram.Samples.Set11
import SphericalDesigns.Gram.Samples.Set12
import SphericalDesigns.Gram.Samples.Set13
import SphericalDesigns.Gram.Samples.Set14
import SphericalDesigns.Gram.Samples.Set15
import SphericalDesigns.Gram.Samples.Set16
import SphericalDesigns.Gram.Samples.Set17
import SphericalDesigns.Gram.Samples.Set18
import SphericalDesigns.Gram.Samples.Set19
import SphericalDesigns.Gram.Samples.Set20
import SphericalDesigns.Gram.Samples.Set21
import SphericalDesigns.Gram.Samples.Set22
import SphericalDesigns.Gram.Samples.Set23
import SphericalDesigns.Gram.Samples.Set24
import SphericalDesigns.Gram.Samples.Set25
import SphericalDesigns.Gram.Samples.Set26
import SphericalDesigns.Gram.Samples.Set27
import SphericalDesigns.Gram.Samples.Set28
import SphericalDesigns.Gram.Samples.Set29
import SphericalDesigns.Gram.Samples.Set30
import SphericalDesigns.Gram.Samples.Set31
import SphericalDesigns.Gram.Samples.Set32
import SphericalDesigns.Gram.Samples.Set33
import SphericalDesigns.Gram.Samples.Set34
import SphericalDesigns.Gram.Samples.Set35
import SphericalDesigns.Gram.Samples.Set36
import SphericalDesigns.Gram.Samples.Set37
import SphericalDesigns.Gram.Samples.Set38
import SphericalDesigns.Gram.Samples.Set39
import SphericalDesigns.Gram.Samples.Set40
import SphericalDesigns.Gram.Samples.Set41
import SphericalDesigns.Gram.Samples.Set42
import SphericalDesigns.Gram.Samples.Set43
import SphericalDesigns.Gram.Samples.Set44
import SphericalDesigns.Gram.Samples.Set45
import SphericalDesigns.Gram.Samples.Set46
import SphericalDesigns.Gram.Samples.Set47
import SphericalDesigns.Gram.Samples.Set48
import SphericalDesigns.Gram.Samples.Set49
import SphericalDesigns.Gram.Samples.Set50
import SphericalDesigns.Gram.Samples.Set51
import SphericalDesigns.Gram.Samples.Set52
import SphericalDesigns.Gram.Samples.Set53
import SphericalDesigns.Gram.Samples.Set54
import SphericalDesigns.Gram.Samples.Set55
import SphericalDesigns.Gram.Samples.Set56
import SphericalDesigns.Gram.Samples.Set57
import SphericalDesigns.Gram.Samples.Set58
import SphericalDesigns.Gram.Samples.Set59
import SphericalDesigns.Gram.Samples.Set60
import SphericalDesigns.Gram.Samples.Set61
import SphericalDesigns.Gram.Samples.Set62
import SphericalDesigns.Gram.Samples.Set63
import SphericalDesigns.Gram.Samples.Set64
import SphericalDesigns.Gram.Samples.Set65
import SphericalDesigns.Gram.Samples.Set66
import SphericalDesigns.Gram.Samples.Set67
import SphericalDesigns.Gram.Samples.Set68
import SphericalDesigns.Gram.Samples.Set69
import SphericalDesigns.Gram.Samples.Set70
import SphericalDesigns.Gram.Samples.Set71
import SphericalDesigns.Gram.Samples.Set72
import SphericalDesigns.Gram.Samples.Set73
import SphericalDesigns.Gram.Samples.Set74
import SphericalDesigns.Gram.Samples.Set75
import SphericalDesigns.Gram.Bank
import SphericalDesigns.Enclosure.Jets

/-! The sampled columns in both polar directions. -/
namespace SphericalDesigns.Construction.Gram
noncomputable section
set_option maxHeartbeats 12000000
set_option maxRecDepth 65536

def families : ℕ → Bank
  | 0 => Set00.value
  | 1 => Set01.value
  | 2 => Set02.value
  | 3 => Set03.value
  | 4 => Set04.value
  | 5 => Set05.value
  | 6 => Set06.value
  | 7 => Set07.value
  | 8 => Set08.value
  | 9 => Set09.value
  | 10 => Set10.value
  | 11 => Set11.value
  | 12 => Set12.value
  | 13 => Set13.value
  | 14 => Set14.value
  | 15 => Set15.value
  | 16 => Set16.value
  | 17 => Set17.value
  | 18 => Set18.value
  | 19 => Set19.value
  | 20 => Set20.value
  | 21 => Set21.value
  | 22 => Set22.value
  | 23 => Set23.value
  | 24 => Set24.value
  | 25 => Set25.value
  | 26 => Set26.value
  | 27 => Set27.value
  | 28 => Set28.value
  | 29 => Set29.value
  | 30 => Set30.value
  | 31 => Set31.value
  | 32 => Set32.value
  | 33 => Set33.value
  | 34 => Set34.value
  | 35 => Set35.value
  | 36 => Set36.value
  | 37 => Set37.value
  | 38 => Set38.value
  | 39 => Set39.value
  | 40 => Set40.value
  | 41 => Set41.value
  | 42 => Set42.value
  | 43 => Set43.value
  | 44 => Set44.value
  | 45 => Set45.value
  | 46 => Set46.value
  | 47 => Set47.value
  | 48 => Set48.value
  | 49 => Set49.value
  | 50 => Set50.value
  | 51 => Set51.value
  | 52 => Set52.value
  | 53 => Set53.value
  | 54 => Set54.value
  | 55 => Set55.value
  | 56 => Set56.value
  | 57 => Set57.value
  | 58 => Set58.value
  | 59 => Set59.value
  | 60 => Set60.value
  | 61 => Set61.value
  | 62 => Set62.value
  | 63 => Set63.value
  | 64 => Set64.value
  | 65 => Set65.value
  | 66 => Set66.value
  | 67 => Set67.value
  | 68 => Set68.value
  | 69 => Set69.value
  | 70 => Set70.value
  | 71 => Set71.value
  | 72 => Set72.value
  | 73 => Set73.value
  | 74 => Set74.value
  | 75 => Set75.value
  | _ => fun _ _ _ => 0

def bank (d : ℕ) := families (d/4) (d%4)

lemma families_ok (k : Fin 76) (j : Fin 4) (e : Bool) (p : Fin 17) :
    sampleTest (4*k.val+j.val) (Enclosure.batchAt k.val j.val) e p.val
      (families k.val j.val e p.val) := by
  fin_cases k
  · exact Set00.bound j e p
  · exact Set01.bound j e p
  · exact Set02.bound j e p
  · exact Set03.bound j e p
  · exact Set04.bound j e p
  · exact Set05.bound j e p
  · exact Set06.bound j e p
  · exact Set07.bound j e p
  · exact Set08.bound j e p
  · exact Set09.bound j e p
  · exact Set10.bound j e p
  · exact Set11.bound j e p
  · exact Set12.bound j e p
  · exact Set13.bound j e p
  · exact Set14.bound j e p
  · exact Set15.bound j e p
  · exact Set16.bound j e p
  · exact Set17.bound j e p
  · exact Set18.bound j e p
  · exact Set19.bound j e p
  · exact Set20.bound j e p
  · exact Set21.bound j e p
  · exact Set22.bound j e p
  · exact Set23.bound j e p
  · exact Set24.bound j e p
  · exact Set25.bound j e p
  · exact Set26.bound j e p
  · exact Set27.bound j e p
  · exact Set28.bound j e p
  · exact Set29.bound j e p
  · exact Set30.bound j e p
  · exact Set31.bound j e p
  · exact Set32.bound j e p
  · exact Set33.bound j e p
  · exact Set34.bound j e p
  · exact Set35.bound j e p
  · exact Set36.bound j e p
  · exact Set37.bound j e p
  · exact Set38.bound j e p
  · exact Set39.bound j e p
  · exact Set40.bound j e p
  · exact Set41.bound j e p
  · exact Set42.bound j e p
  · exact Set43.bound j e p
  · exact Set44.bound j e p
  · exact Set45.bound j e p
  · exact Set46.bound j e p
  · exact Set47.bound j e p
  · exact Set48.bound j e p
  · exact Set49.bound j e p
  · exact Set50.bound j e p
  · exact Set51.bound j e p
  · exact Set52.bound j e p
  · exact Set53.bound j e p
  · exact Set54.bound j e p
  · exact Set55.bound j e p
  · exact Set56.bound j e p
  · exact Set57.bound j e p
  · exact Set58.bound j e p
  · exact Set59.bound j e p
  · exact Set60.bound j e p
  · exact Set61.bound j e p
  · exact Set62.bound j e p
  · exact Set63.bound j e p
  · exact Set64.bound j e p
  · exact Set65.bound j e p
  · exact Set66.bound j e p
  · exact Set67.bound j e p
  · exact Set68.bound j e p
  · exact Set69.bound j e p
  · exact Set70.bound j e p
  · exact Set71.bound j e p
  · exact Set72.bound j e p
  · exact Set73.bound j e p
  · exact Set74.bound j e p
  · exact Set75.bound j e p

theorem bank_checked : Checked bank Enclosure.jet := by
  intro d hd e p hp
  have w := families_ok ⟨d/4,by omega⟩ ⟨d%4,by omega⟩ e ⟨p,hp⟩
  dsimp only at w
  rw [Nat.div_add_mod] at w
  exact w

theorem jet_valid : Valid Enclosure.jet := by
  intro d hd
  obtain ⟨a,b⟩ := Enclosure.checked_jet (show d < 320 by omega)
  exact ⟨hd,a,b⟩

end
end SphericalDesigns.Construction.Gram
