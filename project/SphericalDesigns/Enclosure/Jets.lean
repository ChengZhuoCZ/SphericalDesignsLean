import SphericalDesigns.Enclosure.Jets.Batch00
import SphericalDesigns.Enclosure.Jets.Batch01
import SphericalDesigns.Enclosure.Jets.Batch02
import SphericalDesigns.Enclosure.Jets.Batch03
import SphericalDesigns.Enclosure.Jets.Batch04
import SphericalDesigns.Enclosure.Jets.Batch05
import SphericalDesigns.Enclosure.Jets.Batch06
import SphericalDesigns.Enclosure.Jets.Batch07
import SphericalDesigns.Enclosure.Jets.Batch08
import SphericalDesigns.Enclosure.Jets.Batch09
import SphericalDesigns.Enclosure.Jets.Batch10
import SphericalDesigns.Enclosure.Jets.Batch11
import SphericalDesigns.Enclosure.Jets.Batch12
import SphericalDesigns.Enclosure.Jets.Batch13
import SphericalDesigns.Enclosure.Jets.Batch14
import SphericalDesigns.Enclosure.Jets.Batch15
import SphericalDesigns.Enclosure.Jets.Batch16
import SphericalDesigns.Enclosure.Jets.Batch17
import SphericalDesigns.Enclosure.Jets.Batch18
import SphericalDesigns.Enclosure.Jets.Batch19
import SphericalDesigns.Enclosure.Jets.Batch20
import SphericalDesigns.Enclosure.Jets.Batch21
import SphericalDesigns.Enclosure.Jets.Batch22
import SphericalDesigns.Enclosure.Jets.Batch23
import SphericalDesigns.Enclosure.Jets.Batch24
import SphericalDesigns.Enclosure.Jets.Batch25
import SphericalDesigns.Enclosure.Jets.Batch26
import SphericalDesigns.Enclosure.Jets.Batch27
import SphericalDesigns.Enclosure.Jets.Batch28
import SphericalDesigns.Enclosure.Jets.Batch29
import SphericalDesigns.Enclosure.Jets.Batch30
import SphericalDesigns.Enclosure.Jets.Batch31
import SphericalDesigns.Enclosure.Jets.Batch32
import SphericalDesigns.Enclosure.Jets.Batch33
import SphericalDesigns.Enclosure.Jets.Batch34
import SphericalDesigns.Enclosure.Jets.Batch35
import SphericalDesigns.Enclosure.Jets.Batch36
import SphericalDesigns.Enclosure.Jets.Batch37
import SphericalDesigns.Enclosure.Jets.Batch38
import SphericalDesigns.Enclosure.Jets.Batch39
import SphericalDesigns.Enclosure.Jets.Batch40
import SphericalDesigns.Enclosure.Jets.Batch41
import SphericalDesigns.Enclosure.Jets.Batch42
import SphericalDesigns.Enclosure.Jets.Batch43
import SphericalDesigns.Enclosure.Jets.Batch44
import SphericalDesigns.Enclosure.Jets.Batch45
import SphericalDesigns.Enclosure.Jets.Batch46
import SphericalDesigns.Enclosure.Jets.Batch47
import SphericalDesigns.Enclosure.Jets.Batch48
import SphericalDesigns.Enclosure.Jets.Batch49
import SphericalDesigns.Enclosure.Jets.Batch50
import SphericalDesigns.Enclosure.Jets.Batch51
import SphericalDesigns.Enclosure.Jets.Batch52
import SphericalDesigns.Enclosure.Jets.Batch53
import SphericalDesigns.Enclosure.Jets.Batch54
import SphericalDesigns.Enclosure.Jets.Batch55
import SphericalDesigns.Enclosure.Jets.Batch56
import SphericalDesigns.Enclosure.Jets.Batch57
import SphericalDesigns.Enclosure.Jets.Batch58
import SphericalDesigns.Enclosure.Jets.Batch59
import SphericalDesigns.Enclosure.Jets.Batch60
import SphericalDesigns.Enclosure.Jets.Batch61
import SphericalDesigns.Enclosure.Jets.Batch62
import SphericalDesigns.Enclosure.Jets.Batch63
import SphericalDesigns.Enclosure.Jets.Batch64
import SphericalDesigns.Enclosure.Jets.Batch65
import SphericalDesigns.Enclosure.Jets.Batch66
import SphericalDesigns.Enclosure.Jets.Batch67
import SphericalDesigns.Enclosure.Jets.Batch68
import SphericalDesigns.Enclosure.Jets.Batch69
import SphericalDesigns.Enclosure.Jets.Batch70
import SphericalDesigns.Enclosure.Jets.Batch71
import SphericalDesigns.Enclosure.Jets.Batch72
import SphericalDesigns.Enclosure.Jets.Batch73
import SphericalDesigns.Enclosure.Jets.Batch74
import SphericalDesigns.Enclosure.Jets.Batch75
import SphericalDesigns.Enclosure.Jets.Batch76
import SphericalDesigns.Enclosure.Jets.Batch77
import SphericalDesigns.Enclosure.Jets.Batch78
import SphericalDesigns.Enclosure.Jets.Batch79

/-! Uniform enclosure for all derivative samples. -/
namespace SphericalDesigns.Construction.Enclosure
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 12000000

def batchAt : ℕ → ℕ → ℕ → ℕ
  | 0 => Batch00.sample
  | 1 => Batch01.sample
  | 2 => Batch02.sample
  | 3 => Batch03.sample
  | 4 => Batch04.sample
  | 5 => Batch05.sample
  | 6 => Batch06.sample
  | 7 => Batch07.sample
  | 8 => Batch08.sample
  | 9 => Batch09.sample
  | 10 => Batch10.sample
  | 11 => Batch11.sample
  | 12 => Batch12.sample
  | 13 => Batch13.sample
  | 14 => Batch14.sample
  | 15 => Batch15.sample
  | 16 => Batch16.sample
  | 17 => Batch17.sample
  | 18 => Batch18.sample
  | 19 => Batch19.sample
  | 20 => Batch20.sample
  | 21 => Batch21.sample
  | 22 => Batch22.sample
  | 23 => Batch23.sample
  | 24 => Batch24.sample
  | 25 => Batch25.sample
  | 26 => Batch26.sample
  | 27 => Batch27.sample
  | 28 => Batch28.sample
  | 29 => Batch29.sample
  | 30 => Batch30.sample
  | 31 => Batch31.sample
  | 32 => Batch32.sample
  | 33 => Batch33.sample
  | 34 => Batch34.sample
  | 35 => Batch35.sample
  | 36 => Batch36.sample
  | 37 => Batch37.sample
  | 38 => Batch38.sample
  | 39 => Batch39.sample
  | 40 => Batch40.sample
  | 41 => Batch41.sample
  | 42 => Batch42.sample
  | 43 => Batch43.sample
  | 44 => Batch44.sample
  | 45 => Batch45.sample
  | 46 => Batch46.sample
  | 47 => Batch47.sample
  | 48 => Batch48.sample
  | 49 => Batch49.sample
  | 50 => Batch50.sample
  | 51 => Batch51.sample
  | 52 => Batch52.sample
  | 53 => Batch53.sample
  | 54 => Batch54.sample
  | 55 => Batch55.sample
  | 56 => Batch56.sample
  | 57 => Batch57.sample
  | 58 => Batch58.sample
  | 59 => Batch59.sample
  | 60 => Batch60.sample
  | 61 => Batch61.sample
  | 62 => Batch62.sample
  | 63 => Batch63.sample
  | 64 => Batch64.sample
  | 65 => Batch65.sample
  | 66 => Batch66.sample
  | 67 => Batch67.sample
  | 68 => Batch68.sample
  | 69 => Batch69.sample
  | 70 => Batch70.sample
  | 71 => Batch71.sample
  | 72 => Batch72.sample
  | 73 => Batch73.sample
  | 74 => Batch74.sample
  | 75 => Batch75.sample
  | 76 => Batch76.sample
  | 77 => Batch77.sample
  | 78 => Batch78.sample
  | 79 => Batch79.sample
  | _ => fun _ _ => 0

theorem batches (a : Fin 80) (j : Fin 4) :
    batchAt a.val j.val 0 = vector (4*a.val+j.val) ∧ jetOK (batchAt a.val j.val) := by
  fin_cases a
  · exact ⟨rfl,Batch00.validated j⟩
  · exact ⟨rfl,Batch01.validated j⟩
  · exact ⟨rfl,Batch02.validated j⟩
  · exact ⟨rfl,Batch03.validated j⟩
  · exact ⟨rfl,Batch04.validated j⟩
  · exact ⟨rfl,Batch05.validated j⟩
  · exact ⟨rfl,Batch06.validated j⟩
  · exact ⟨rfl,Batch07.validated j⟩
  · exact ⟨rfl,Batch08.validated j⟩
  · exact ⟨rfl,Batch09.validated j⟩
  · exact ⟨rfl,Batch10.validated j⟩
  · exact ⟨rfl,Batch11.validated j⟩
  · exact ⟨rfl,Batch12.validated j⟩
  · exact ⟨rfl,Batch13.validated j⟩
  · exact ⟨rfl,Batch14.validated j⟩
  · exact ⟨rfl,Batch15.validated j⟩
  · exact ⟨rfl,Batch16.validated j⟩
  · exact ⟨rfl,Batch17.validated j⟩
  · exact ⟨rfl,Batch18.validated j⟩
  · exact ⟨rfl,Batch19.validated j⟩
  · exact ⟨rfl,Batch20.validated j⟩
  · exact ⟨rfl,Batch21.validated j⟩
  · exact ⟨rfl,Batch22.validated j⟩
  · exact ⟨rfl,Batch23.validated j⟩
  · exact ⟨rfl,Batch24.validated j⟩
  · exact ⟨rfl,Batch25.validated j⟩
  · exact ⟨rfl,Batch26.validated j⟩
  · exact ⟨rfl,Batch27.validated j⟩
  · exact ⟨rfl,Batch28.validated j⟩
  · exact ⟨rfl,Batch29.validated j⟩
  · exact ⟨rfl,Batch30.validated j⟩
  · exact ⟨rfl,Batch31.validated j⟩
  · exact ⟨rfl,Batch32.validated j⟩
  · exact ⟨rfl,Batch33.validated j⟩
  · exact ⟨rfl,Batch34.validated j⟩
  · exact ⟨rfl,Batch35.validated j⟩
  · exact ⟨rfl,Batch36.validated j⟩
  · exact ⟨rfl,Batch37.validated j⟩
  · exact ⟨rfl,Batch38.validated j⟩
  · exact ⟨rfl,Batch39.validated j⟩
  · exact ⟨rfl,Batch40.validated j⟩
  · exact ⟨rfl,Batch41.validated j⟩
  · exact ⟨rfl,Batch42.validated j⟩
  · exact ⟨rfl,Batch43.validated j⟩
  · exact ⟨rfl,Batch44.validated j⟩
  · exact ⟨rfl,Batch45.validated j⟩
  · exact ⟨rfl,Batch46.validated j⟩
  · exact ⟨rfl,Batch47.validated j⟩
  · exact ⟨rfl,Batch48.validated j⟩
  · exact ⟨rfl,Batch49.validated j⟩
  · exact ⟨rfl,Batch50.validated j⟩
  · exact ⟨rfl,Batch51.validated j⟩
  · exact ⟨rfl,Batch52.validated j⟩
  · exact ⟨rfl,Batch53.validated j⟩
  · exact ⟨rfl,Batch54.validated j⟩
  · exact ⟨rfl,Batch55.validated j⟩
  · exact ⟨rfl,Batch56.validated j⟩
  · exact ⟨rfl,Batch57.validated j⟩
  · exact ⟨rfl,Batch58.validated j⟩
  · exact ⟨rfl,Batch59.validated j⟩
  · exact ⟨rfl,Batch60.validated j⟩
  · exact ⟨rfl,Batch61.validated j⟩
  · exact ⟨rfl,Batch62.validated j⟩
  · exact ⟨rfl,Batch63.validated j⟩
  · exact ⟨rfl,Batch64.validated j⟩
  · exact ⟨rfl,Batch65.validated j⟩
  · exact ⟨rfl,Batch66.validated j⟩
  · exact ⟨rfl,Batch67.validated j⟩
  · exact ⟨rfl,Batch68.validated j⟩
  · exact ⟨rfl,Batch69.validated j⟩
  · exact ⟨rfl,Batch70.validated j⟩
  · exact ⟨rfl,Batch71.validated j⟩
  · exact ⟨rfl,Batch72.validated j⟩
  · exact ⟨rfl,Batch73.validated j⟩
  · exact ⟨rfl,Batch74.validated j⟩
  · exact ⟨rfl,Batch75.validated j⟩
  · exact ⟨rfl,Batch76.validated j⟩
  · exact ⟨rfl,Batch77.validated j⟩
  · exact ⟨rfl,Batch78.validated j⟩
  · exact ⟨rfl,Batch79.validated j⟩

def jet (d : ℕ) := batchAt (d/4) (d%4)

theorem checked_jet {d : ℕ} (hd : d < 320) :
    jet d 0 = vector d ∧ jetOK (jet d) := by
  have h := batches ⟨d/4,by omega⟩ ⟨d%4,by omega⟩
  dsimp only at h
  rw [Nat.div_add_mod] at h
  exact h

theorem all_derivatives {d p k : ℕ} (hd : d < 320) (hp : p ≤ 15) (hk : k ≤ 2160) :
    |fieldValue (jet d) k p - Bessel.K k p (arg (location d))| ≤ 1/10^78 :=
  jet_uniform hd (checked_jet hd).1 (checked_jet hd).2 hp hk

end
end SphericalDesigns.Construction.Enclosure
