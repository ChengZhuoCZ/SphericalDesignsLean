import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows338 : Fast.Chunk cfg 338 1 :=
  Fast.Band.valid (r:=7) (k:=48) (s:=2) (by decide +kernel)
theorem rows339 : Fast.Chunk cfg 339 4 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)
theorem rows343 : Fast.Chunk cfg 343 4 :=
  Fast.Band.valid (r:=8) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119
