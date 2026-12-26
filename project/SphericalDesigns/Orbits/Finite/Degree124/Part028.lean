import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows84 : Fast.Chunk cfg 84 1 :=
  Fast.Band.valid (r:=0) (k:=85) (s:=1) (by decide +kernel)
theorem rows85 : Fast.Chunk cfg 85 1 :=
  Fast.Band.valid (r:=0) (k:=86) (s:=1) (by decide +kernel)
theorem rows86 : Fast.Chunk cfg 86 1 :=
  Fast.Band.valid (r:=0) (k:=87) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
