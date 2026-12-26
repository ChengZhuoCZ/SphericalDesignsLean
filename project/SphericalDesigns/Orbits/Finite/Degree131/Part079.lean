import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows473 : Fast.Chunk cfg 473 2 :=
  Fast.Band.valid (r:=9) (k:=48) (s:=2) (by decide +kernel)
theorem rows475 : Fast.Chunk cfg 475 2 :=
  Fast.Band.valid (r:=9) (k:=52) (s:=2) (by decide +kernel)
theorem rows477 : Fast.Chunk cfg 477 2 :=
  Fast.Band.valid (r:=9) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
