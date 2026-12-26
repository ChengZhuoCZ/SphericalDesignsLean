import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows449 : Fast.Chunk cfg 449 2 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=2) (by decide +kernel)
theorem rows451 : Fast.Chunk cfg 451 2 :=
  Fast.Band.valid (r:=9) (k:=4) (s:=2) (by decide +kernel)
theorem rows453 : Fast.Chunk cfg 453 2 :=
  Fast.Band.valid (r:=9) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
