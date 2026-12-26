import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows336 : Fast.Chunk cfg 336 1 :=
  Fast.Band.valid (r:=2) (k:=71) (s:=1) (by decide +kernel)
theorem rows337 : Fast.Chunk cfg 337 1 :=
  Fast.Band.valid (r:=2) (k:=72) (s:=1) (by decide +kernel)
theorem rows338 : Fast.Chunk cfg 338 1 :=
  Fast.Band.valid (r:=2) (k:=73) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
