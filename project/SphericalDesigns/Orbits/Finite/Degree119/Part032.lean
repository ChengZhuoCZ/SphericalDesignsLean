import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows371 : Fast.Chunk cfg 371 3 :=
  Fast.Band.valid (r:=9) (k:=24) (s:=2) (by decide +kernel)
theorem rows374 : Fast.Chunk cfg 374 4 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=2) (by decide +kernel)
theorem rows378 : Fast.Chunk cfg 378 4 :=
  Fast.Band.valid (r:=10) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119
