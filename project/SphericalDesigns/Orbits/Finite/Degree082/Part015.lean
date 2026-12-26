import SphericalDesigns.Orbits.Finite.Degree082.Inputs

namespace SphericalDesigns.Orbits.Degree082
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows222 : Fast.Chunk cfg 222 2 :=
  Fast.Band.valid (r:=2) (k:=65) (s:=1) (by decide +kernel)
theorem rows224 : Fast.Chunk cfg 224 5 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=1) (by decide +kernel)
theorem rows229 : Fast.Chunk cfg 229 5 :=
  Fast.Band.valid (r:=3) (k:=5) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree082
