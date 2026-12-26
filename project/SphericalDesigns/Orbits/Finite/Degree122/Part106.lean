import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows318 : Fast.Chunk cfg 318 1 :=
  Fast.Band.valid (r:=2) (k:=81) (s:=1) (by decide +kernel)
theorem rows319 : Fast.Chunk cfg 319 1 :=
  Fast.Band.valid (r:=2) (k:=82) (s:=1) (by decide +kernel)
theorem rows320 : Fast.Chunk cfg 320 1 :=
  Fast.Band.valid (r:=2) (k:=83) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
