import SphericalDesigns.Stencil.Rows.S00
import SphericalDesigns.Stencil.Rows.S01
import SphericalDesigns.Stencil.Rows.S02
import SphericalDesigns.Stencil.Rows.S03
import SphericalDesigns.Stencil.Rows.S04
import SphericalDesigns.Stencil.Rows.S05
import SphericalDesigns.Stencil.Rows.S06
import SphericalDesigns.Stencil.Rows.S07
import SphericalDesigns.Stencil.Rows.S08
import SphericalDesigns.Stencil.Rows.S09
import SphericalDesigns.Stencil.Rows.S10
import SphericalDesigns.Stencil.Rows.S11
import SphericalDesigns.Stencil.Rows.S12
import SphericalDesigns.Stencil.Rows.S13
import SphericalDesigns.Stencil.Rows.S14
import SphericalDesigns.Stencil.Rows.S15
import SphericalDesigns.Stencil.Rows.S16
import SphericalDesigns.Stencil.Rows.S17
import SphericalDesigns.Stencil.Rows.S18
import SphericalDesigns.Stencil.Rows.S19
import SphericalDesigns.Stencil.Rows.S20
import SphericalDesigns.Stencil.Rows.S21
import SphericalDesigns.Stencil.Rows.S22
import SphericalDesigns.Stencil.Rows.S23
import SphericalDesigns.Stencil.Rows.S24
import SphericalDesigns.Stencil.Rows.S25
import SphericalDesigns.Stencil.Rows.S26
import SphericalDesigns.Stencil.Rows.S27
import SphericalDesigns.Stencil.Rows.S28
import SphericalDesigns.Stencil.Rows.S29
import SphericalDesigns.Stencil.Rows.S30
import SphericalDesigns.Stencil.Rows.S31
import SphericalDesigns.Stencil.Rows.S32
import SphericalDesigns.Stencil.Rows.S33
import SphericalDesigns.Stencil.Rows.S34
import SphericalDesigns.Stencil.Rows.S35
import SphericalDesigns.Stencil.Rows.S36
import SphericalDesigns.Stencil.Rows.S37
import SphericalDesigns.Stencil.Rows.S38
import SphericalDesigns.Stencil.Rows.S39
import SphericalDesigns.Stencil.Rows.S40
import SphericalDesigns.Stencil.Rows.S41
import SphericalDesigns.Stencil.Rows.S42
import SphericalDesigns.Stencil.Rows.S43
import SphericalDesigns.Stencil.Rows.S44
import SphericalDesigns.Stencil.Rows.S45
import SphericalDesigns.Stencil.Rows.S46
import SphericalDesigns.Stencil.Rows.S47
import SphericalDesigns.Stencil.Rows.S48
import SphericalDesigns.Stencil.Rows.S49
import SphericalDesigns.Stencil.Rows.S50
import SphericalDesigns.Stencil.Rows.S51
import SphericalDesigns.Stencil.Rows.S52
import SphericalDesigns.Stencil.Rows.S53
import SphericalDesigns.Stencil.Rows.S54
import SphericalDesigns.Stencil.Rows.S55
import SphericalDesigns.Stencil.Rows.S56
import SphericalDesigns.Stencil.Rows.S57
import SphericalDesigns.Stencil.Rows.S58
import SphericalDesigns.Stencil.Rows.S59
import SphericalDesigns.Stencil.Rows.S60
import SphericalDesigns.Stencil.Rows.S61
import SphericalDesigns.Stencil.Rows.S62
import SphericalDesigns.Stencil.Rows.S63

namespace SphericalDesigns.Construction.Stencil
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
theorem samples_checked : Range streams 0 512 :=
  (append (append (append (append (append (append S00.good S01.good) (append S02.good S03.good)) (append (append S04.good S05.good) (append S06.good S07.good))) (append (append (append S08.good S09.good) (append S10.good S11.good)) (append (append S12.good S13.good) (append S14.good S15.good)))) (append (append (append (append S16.good S17.good) (append S18.good S19.good)) (append (append S20.good S21.good) (append S22.good S23.good))) (append (append (append S24.good S25.good) (append S26.good S27.good)) (append (append S28.good S29.good) (append S30.good S31.good))))) (append (append (append (append (append S32.good S33.good) (append S34.good S35.good)) (append (append S36.good S37.good) (append S38.good S39.good))) (append (append (append S40.good S41.good) (append S42.good S43.good)) (append (append S44.good S45.good) (append S46.good S47.good)))) (append (append (append (append S48.good S49.good) (append S50.good S51.good)) (append (append S52.good S53.good) (append S54.good S55.good))) (append (append (append S56.good S57.good) (append S58.good S59.good)) (append (append S60.good S61.good) (append S62.good S63.good))))))
end
end SphericalDesigns.Construction.Stencil
