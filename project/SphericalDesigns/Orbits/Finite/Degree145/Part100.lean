import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows300 : Fast.Chunk cfg 300 1 :=
  Fast.Band.valid (r:=4) (k:=42) (s:=2) (by decide +kernel)
theorem rows301 : Fast.Chunk cfg 301 1 :=
  Fast.Band.valid (r:=4) (k:=44) (s:=2) (by decide +kernel)
theorem rows302 : Fast.Chunk cfg 302 1 :=
  Fast.Band.valid (r:=4) (k:=46) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
