import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows171 : Fast.Chunk cfg 171 1 :=
  Fast.Band.valid (r:=1) (k:=49) (s:=1) (by decide +kernel)
theorem rows172 : Fast.Chunk cfg 172 1 :=
  Fast.Band.valid (r:=1) (k:=50) (s:=1) (by decide +kernel)
theorem rows173 : Fast.Chunk cfg 173 1 :=
  Fast.Band.valid (r:=1) (k:=51) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
