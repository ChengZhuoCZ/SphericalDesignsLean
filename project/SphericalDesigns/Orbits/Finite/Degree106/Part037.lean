import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows221 : Fast.Chunk cfg 221 2 :=
  Fast.Band.valid (r:=2) (k:=16) (s:=1) (by decide +kernel)
theorem rows223 : Fast.Chunk cfg 223 2 :=
  Fast.Band.valid (r:=2) (k:=18) (s:=1) (by decide +kernel)
theorem rows225 : Fast.Chunk cfg 225 2 :=
  Fast.Band.valid (r:=2) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
