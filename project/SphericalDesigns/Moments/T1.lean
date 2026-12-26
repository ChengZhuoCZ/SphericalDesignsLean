import SphericalDesigns.Moments.T1.Block00
import SphericalDesigns.Moments.T1.Block01
import SphericalDesigns.Moments.T1.Block02
import SphericalDesigns.Moments.T1.Block03
import SphericalDesigns.Moments.T1.Block04
import SphericalDesigns.Moments.T1.Block05
import SphericalDesigns.Moments.T1.Block06
import SphericalDesigns.Moments.T1.Block07
import SphericalDesigns.Moments.T1.Block08
import SphericalDesigns.Moments.T1.Block09
import SphericalDesigns.Moments.T1.Block10
import SphericalDesigns.Moments.T1.Block11
import SphericalDesigns.Moments.T1.Block12
import SphericalDesigns.Moments.T1.Block13
import SphericalDesigns.Moments.T1.Block14
import SphericalDesigns.Moments.T1.Block15
import SphericalDesigns.Moments.T1.Block16
import SphericalDesigns.Moments.T1.Block17
import SphericalDesigns.Moments.T1.Block18
import SphericalDesigns.Moments.T1.Block19
import SphericalDesigns.Moments.T1.Block20
import SphericalDesigns.Moments.T1.Block21
import SphericalDesigns.Moments.T1.Block22
import SphericalDesigns.Moments.T1.Block23
import SphericalDesigns.Moments.T1.Block24
import SphericalDesigns.Moments.T1.Block25
import SphericalDesigns.Moments.T1.Block26
import SphericalDesigns.Moments.T1.Block27
import SphericalDesigns.Moments.T1.Block28
import SphericalDesigns.Moments.T1.Block29
import SphericalDesigns.Moments.T1.Block30
import SphericalDesigns.Moments.T1.Block31
import SphericalDesigns.Moments.T1.Block32
import SphericalDesigns.Moments.T1.Block33
import SphericalDesigns.Moments.T1.Block34
import SphericalDesigns.Moments.T1.Block35
import SphericalDesigns.Moments.T1.Block36
import SphericalDesigns.Moments.T1.Block37
import SphericalDesigns.Moments.T1.Block38
import SphericalDesigns.Moments.T1.Block39
import SphericalDesigns.Moments.T1.Block40
import SphericalDesigns.Moments.T1.Block41
import SphericalDesigns.Moments.T1.Block42
import SphericalDesigns.Moments.T1.Block43
import SphericalDesigns.Moments.T1.Block44
import SphericalDesigns.Moments.T1.Block45
import SphericalDesigns.Moments.T1.Block46
import SphericalDesigns.Moments.T1.Block47
import SphericalDesigns.Moments.T1.Block48
import SphericalDesigns.Moments.T1.Block49
import SphericalDesigns.Moments.T1.Block50
import SphericalDesigns.Moments.T1.Block51
import SphericalDesigns.Moments.T1.Block52
import SphericalDesigns.Moments.T1.Block53
import SphericalDesigns.Moments.T1.Block54
import SphericalDesigns.Moments.T1.Block55
import SphericalDesigns.Moments.T1.Block56
import SphericalDesigns.Moments.T1.Block57
import SphericalDesigns.Moments.T1.Block58
import SphericalDesigns.Moments.T1.Block59
import SphericalDesigns.Moments.T1.Block60
import SphericalDesigns.Moments.T1.Block61
import SphericalDesigns.Moments.T1.Block62
import SphericalDesigns.Moments.T1.Block63
import SphericalDesigns.Moments.T1.Block64
import SphericalDesigns.Moments.T1.Block65
import SphericalDesigns.Moments.T1.Block66
import SphericalDesigns.Moments.T1.Block67
import SphericalDesigns.Moments.T1.Block68
import SphericalDesigns.Moments.T1.Block69
import SphericalDesigns.Moments.T1.Block70
import SphericalDesigns.Moments.T1.Block71
import SphericalDesigns.Moments.T1.Block72
import SphericalDesigns.Moments.T1.Block73
import SphericalDesigns.Moments.T1.Block74
import SphericalDesigns.Moments.T1.Block75
import SphericalDesigns.Moments.T1.Block76
import SphericalDesigns.Moments.T1.Block77
import SphericalDesigns.Moments.T1.Block78
import SphericalDesigns.Moments.T1.Block79
import SphericalDesigns.Moments.T1.Block80
import SphericalDesigns.Moments.Pieces

/-! All integral rows, including the diagonal boundary between batches. -/
namespace SphericalDesigns.Construction.Moments.T1
noncomputable section
set_option maxHeartbeats 14000000
set_option maxRecDepth 65536

def batches : ℕ → Lines
  | 0 => Block00.sample
  | 1 => Block01.sample
  | 2 => Block02.sample
  | 3 => Block03.sample
  | 4 => Block04.sample
  | 5 => Block05.sample
  | 6 => Block06.sample
  | 7 => Block07.sample
  | 8 => Block08.sample
  | 9 => Block09.sample
  | 10 => Block10.sample
  | 11 => Block11.sample
  | 12 => Block12.sample
  | 13 => Block13.sample
  | 14 => Block14.sample
  | 15 => Block15.sample
  | 16 => Block16.sample
  | 17 => Block17.sample
  | 18 => Block18.sample
  | 19 => Block19.sample
  | 20 => Block20.sample
  | 21 => Block21.sample
  | 22 => Block22.sample
  | 23 => Block23.sample
  | 24 => Block24.sample
  | 25 => Block25.sample
  | 26 => Block26.sample
  | 27 => Block27.sample
  | 28 => Block28.sample
  | 29 => Block29.sample
  | 30 => Block30.sample
  | 31 => Block31.sample
  | 32 => Block32.sample
  | 33 => Block33.sample
  | 34 => Block34.sample
  | 35 => Block35.sample
  | 36 => Block36.sample
  | 37 => Block37.sample
  | 38 => Block38.sample
  | 39 => Block39.sample
  | 40 => Block40.sample
  | 41 => Block41.sample
  | 42 => Block42.sample
  | 43 => Block43.sample
  | 44 => Block44.sample
  | 45 => Block45.sample
  | 46 => Block46.sample
  | 47 => Block47.sample
  | 48 => Block48.sample
  | 49 => Block49.sample
  | 50 => Block50.sample
  | 51 => Block51.sample
  | 52 => Block52.sample
  | 53 => Block53.sample
  | 54 => Block54.sample
  | 55 => Block55.sample
  | 56 => Block56.sample
  | 57 => Block57.sample
  | 58 => Block58.sample
  | 59 => Block59.sample
  | 60 => Block60.sample
  | 61 => Block61.sample
  | 62 => Block62.sample
  | 63 => Block63.sample
  | 64 => Block64.sample
  | 65 => Block65.sample
  | 66 => Block66.sample
  | 67 => Block67.sample
  | 68 => Block68.sample
  | 69 => Block69.sample
  | 70 => Block70.sample
  | 71 => Block71.sample
  | 72 => Block72.sample
  | 73 => Block73.sample
  | 74 => Block74.sample
  | 75 => Block75.sample
  | 76 => Block76.sample
  | 77 => Block77.sample
  | 78 => Block78.sample
  | 79 => Block79.sample
  | 80 => Block80.sample
  | _ => fun _ => default

theorem verified : Pieces 1 batches := by
  constructor
  · intro k j
    fin_cases k
    · exact Block00.validated j
    · exact Block01.validated j
    · exact Block02.validated j
    · exact Block03.validated j
    · exact Block04.validated j
    · exact Block05.validated j
    · exact Block06.validated j
    · exact Block07.validated j
    · exact Block08.validated j
    · exact Block09.validated j
    · exact Block10.validated j
    · exact Block11.validated j
    · exact Block12.validated j
    · exact Block13.validated j
    · exact Block14.validated j
    · exact Block15.validated j
    · exact Block16.validated j
    · exact Block17.validated j
    · exact Block18.validated j
    · exact Block19.validated j
    · exact Block20.validated j
    · exact Block21.validated j
    · exact Block22.validated j
    · exact Block23.validated j
    · exact Block24.validated j
    · exact Block25.validated j
    · exact Block26.validated j
    · exact Block27.validated j
    · exact Block28.validated j
    · exact Block29.validated j
    · exact Block30.validated j
    · exact Block31.validated j
    · exact Block32.validated j
    · exact Block33.validated j
    · exact Block34.validated j
    · exact Block35.validated j
    · exact Block36.validated j
    · exact Block37.validated j
    · exact Block38.validated j
    · exact Block39.validated j
    · exact Block40.validated j
    · exact Block41.validated j
    · exact Block42.validated j
    · exact Block43.validated j
    · exact Block44.validated j
    · exact Block45.validated j
    · exact Block46.validated j
    · exact Block47.validated j
    · exact Block48.validated j
    · exact Block49.validated j
    · exact Block50.validated j
    · exact Block51.validated j
    · exact Block52.validated j
    · exact Block53.validated j
    · exact Block54.validated j
    · exact Block55.validated j
    · exact Block56.validated j
    · exact Block57.validated j
    · exact Block58.validated j
    · exact Block59.validated j
    · exact Block60.validated j
    · exact Block61.validated j
    · exact Block62.validated j
    · exact Block63.validated j
    · exact Block64.validated j
    · exact Block65.validated j
    · exact Block66.validated j
    · exact Block67.validated j
    · exact Block68.validated j
    · exact Block69.validated j
    · exact Block70.validated j
    · exact Block71.validated j
    · exact Block72.validated j
    · exact Block73.validated j
    · exact Block74.validated j
    · exact Block75.validated j
    · exact Block76.validated j
    · exact Block77.validated j
    · exact Block78.validated j
    · exact Block79.validated j
  · intro k
    fin_cases k <;> rfl
  · exact Block80.validated 0

end
end SphericalDesigns.Construction.Moments.T1
