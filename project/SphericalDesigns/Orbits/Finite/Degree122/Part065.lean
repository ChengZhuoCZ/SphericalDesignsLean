import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows195 : Fast.Chunk cfg 195 1 :=
  Fast.Band.valid (r:=1) (k:=73) (s:=1) (by decide +kernel)
theorem rows196 : Fast.Chunk cfg 196 1 :=
  Fast.Band.valid (r:=1) (k:=74) (s:=1) (by decide +kernel)
theorem rows197 : Fast.Chunk cfg 197 1 :=
  Fast.Band.valid (r:=1) (k:=75) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
