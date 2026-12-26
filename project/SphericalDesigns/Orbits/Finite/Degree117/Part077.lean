import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows231 : Fast.Chunk cfg 231 1 :=
  Fast.Band.valid (r:=4) (k:=16) (s:=2) (by decide +kernel)
theorem rows232 : Fast.Chunk cfg 232 1 :=
  Fast.Band.valid (r:=4) (k:=18) (s:=2) (by decide +kernel)
theorem rows233 : Fast.Chunk cfg 233 1 :=
  Fast.Band.valid (r:=4) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
