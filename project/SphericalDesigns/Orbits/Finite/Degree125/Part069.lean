import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows411 : Fast.Chunk cfg 411 2 :=
  Fast.Band.valid (r:=7) (k:=68) (s:=2) (by decide +kernel)
theorem rows413 : Fast.Chunk cfg 413 2 :=
  Fast.Band.valid (r:=7) (k:=72) (s:=2) (by decide +kernel)
theorem rows415 : Fast.Chunk cfg 415 2 :=
  Fast.Band.valid (r:=7) (k:=76) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
