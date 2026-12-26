import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows456 : Fast.Chunk cfg 456 1 :=
  Fast.Band.valid (r:=4) (k:=5) (s:=1) (by decide +kernel)
theorem rows457 : Fast.Chunk cfg 457 1 :=
  Fast.Band.valid (r:=4) (k:=6) (s:=1) (by decide +kernel)
theorem rows458 : Fast.Chunk cfg 458 1 :=
  Fast.Band.valid (r:=4) (k:=7) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
