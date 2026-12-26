import SphericalDesigns.Orbits.Finite.Degree082.Inputs

namespace SphericalDesigns.Orbits.Degree082
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows147 : Fast.Chunk cfg 147 5 :=
  Fast.Band.valid (r:=1) (k:=65) (s:=1) (by decide +kernel)
theorem rows152 : Fast.Chunk cfg 152 5 :=
  Fast.Band.valid (r:=1) (k:=70) (s:=1) (by decide +kernel)
theorem rows157 : Fast.Chunk cfg 157 5 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree082
