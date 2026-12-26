import SphericalDesigns.Deficit.Rows.P00
import SphericalDesigns.Deficit.Rows.P01
import SphericalDesigns.Deficit.Rows.P02
import SphericalDesigns.Deficit.Rows.P03
import SphericalDesigns.Deficit.Rows.P04
import SphericalDesigns.Deficit.Rows.P05
import SphericalDesigns.Deficit.Rows.P06
import SphericalDesigns.Deficit.Rows.P07
import SphericalDesigns.Deficit.Rows.P08
import SphericalDesigns.Deficit.Rows.P09
import SphericalDesigns.Deficit.Rows.P10
import SphericalDesigns.Deficit.Rows.P11
import SphericalDesigns.Deficit.Rows.P12
import SphericalDesigns.Deficit.Rows.P13
import SphericalDesigns.Deficit.Rows.P14
import SphericalDesigns.Deficit.Rows.P15
import SphericalDesigns.Deficit.Rows.P16
import SphericalDesigns.Deficit.Rows.P17
import SphericalDesigns.Deficit.Rows.P18
import SphericalDesigns.Deficit.Rows.P19
import SphericalDesigns.Deficit.Rows.P20
import SphericalDesigns.Deficit.Rows.P21
import SphericalDesigns.Deficit.Rows.P22
import SphericalDesigns.Deficit.Rows.P23
import SphericalDesigns.Deficit.Rows.P24
import SphericalDesigns.Deficit.Rows.P25
import SphericalDesigns.Deficit.Rows.P26
import SphericalDesigns.Deficit.Rows.P27
import SphericalDesigns.Deficit.Rows.P28
import SphericalDesigns.Deficit.Rows.P29
import SphericalDesigns.Deficit.Rows.P30
import SphericalDesigns.Deficit.Rows.P31

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
theorem samples_checked : Span streams 0 512 :=
  (append (append (append (append (append P00.good P01.good) (append P02.good P03.good)) (append (append P04.good P05.good) (append P06.good P07.good))) (append (append (append P08.good P09.good) (append P10.good P11.good)) (append (append P12.good P13.good) (append P14.good P15.good)))) (append (append (append (append P16.good P17.good) (append P18.good P19.good)) (append (append P20.good P21.good) (append P22.good P23.good))) (append (append (append P24.good P25.good) (append P26.good P27.good)) (append (append P28.good P29.good) (append P30.good P31.good)))))
end
end SphericalDesigns.Construction.Deficit
