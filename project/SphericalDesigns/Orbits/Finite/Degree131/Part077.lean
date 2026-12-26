import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows461 : Fast.Chunk cfg 461 2 :=
  Fast.Band.valid (r:=9) (k:=24) (s:=2) (by decide +kernel)
theorem rows463 : Fast.Chunk cfg 463 2 :=
  Fast.Band.valid (r:=9) (k:=28) (s:=2) (by decide +kernel)
theorem rows465 : Fast.Chunk cfg 465 2 :=
  Fast.Band.valid (r:=9) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
