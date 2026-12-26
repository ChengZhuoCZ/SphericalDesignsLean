import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows311 : Fast.Chunk cfg 311 2 :=
  Fast.Band.valid (r:=5) (k:=44) (s:=2) (by decide +kernel)
theorem rows313 : Fast.Chunk cfg 313 2 :=
  Fast.Band.valid (r:=5) (k:=48) (s:=2) (by decide +kernel)
theorem rows315 : Fast.Chunk cfg 315 2 :=
  Fast.Band.valid (r:=5) (k:=52) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
