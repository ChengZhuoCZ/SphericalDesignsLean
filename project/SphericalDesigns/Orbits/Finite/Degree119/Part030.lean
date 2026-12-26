import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows347 : Fast.Chunk cfg 347 4 :=
  Fast.Band.valid (r:=8) (k:=16) (s:=2) (by decide +kernel)
theorem rows351 : Fast.Chunk cfg 351 4 :=
  Fast.Band.valid (r:=8) (k:=24) (s:=2) (by decide +kernel)
theorem rows355 : Fast.Chunk cfg 355 4 :=
  Fast.Band.valid (r:=8) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119
