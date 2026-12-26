import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows431 : Fast.Chunk cfg 431 2 :=
  Fast.Band.valid (r:=8) (k:=32) (s:=2) (by decide +kernel)
theorem rows433 : Fast.Chunk cfg 433 2 :=
  Fast.Band.valid (r:=8) (k:=36) (s:=2) (by decide +kernel)
theorem rows435 : Fast.Chunk cfg 435 2 :=
  Fast.Band.valid (r:=8) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
