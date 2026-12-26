import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows336 : Fast.Chunk cfg 336 1 :=
  Fast.Band.valid (r:=6) (k:=2) (s:=2) (by decide +kernel)
theorem rows337 : Fast.Chunk cfg 337 1 :=
  Fast.Band.valid (r:=6) (k:=4) (s:=2) (by decide +kernel)
theorem rows338 : Fast.Chunk cfg 338 1 :=
  Fast.Band.valid (r:=6) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
