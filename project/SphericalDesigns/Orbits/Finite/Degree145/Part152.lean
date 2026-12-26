import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows456 : Fast.Chunk cfg 456 1 :=
  Fast.Band.valid (r:=6) (k:=98) (s:=2) (by decide +kernel)
theorem rows457 : Fast.Chunk cfg 457 1 :=
  Fast.Band.valid (r:=6) (k:=100) (s:=2) (by decide +kernel)
theorem rows458 : Fast.Chunk cfg 458 1 :=
  Fast.Band.valid (r:=6) (k:=102) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
