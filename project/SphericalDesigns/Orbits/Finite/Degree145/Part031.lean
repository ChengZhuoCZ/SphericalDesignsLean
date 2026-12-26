import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows93 : Fast.Chunk cfg 93 1 :=
  Fast.Band.valid (r:=1) (k:=42) (s:=2) (by decide +kernel)
theorem rows94 : Fast.Chunk cfg 94 1 :=
  Fast.Band.valid (r:=1) (k:=44) (s:=2) (by decide +kernel)
theorem rows95 : Fast.Chunk cfg 95 1 :=
  Fast.Band.valid (r:=1) (k:=46) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
