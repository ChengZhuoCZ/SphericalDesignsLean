import SphericalDesigns.Polar954.All
import SphericalDesigns.PolarGridBlend
import SphericalDesigns.PolarFFT954.PhysicalTable
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
open Latitude.Kernel.Characteristic.Wide.PolarGrid
set_option maxRecDepth 131072
set_option maxHeartbeats 0
private theorem equalSource:∀u:Fin 1537, Packed.word polarWord u.val=C954.trace49 u.val:=by decide +kernel
theorem table_true(k:ℤ)(h:k.natAbs<1537):Holds B (tab k) (gRaw 954 (C954.αr:ℝ) ((k:ℝ)/1024)):=by
 unfold tab;rw[equalSource ⟨k.natAbs,h⟩];exact C954.signed_grid49 k h
#print axioms table_true
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
