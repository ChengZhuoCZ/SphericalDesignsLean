import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows437 : Fast.Chunk cfg 437 2 :=
  Fast.Band.valid (r:=8) (k:=44) (s:=2) (by decide +kernel)
theorem rows439 : Fast.Chunk cfg 439 2 :=
  Fast.Band.valid (r:=8) (k:=48) (s:=2) (by decide +kernel)
theorem rows441 : Fast.Chunk cfg 441 2 :=
  Fast.Band.valid (r:=8) (k:=52) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
