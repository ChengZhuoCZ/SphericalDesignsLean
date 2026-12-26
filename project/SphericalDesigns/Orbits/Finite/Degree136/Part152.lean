import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows456 : Fast.Chunk cfg 456 1 :=
  Fast.Band.valid (r:=3) (k:=70) (s:=1) (by decide +kernel)
theorem rows457 : Fast.Chunk cfg 457 1 :=
  Fast.Band.valid (r:=3) (k:=71) (s:=1) (by decide +kernel)
theorem rows458 : Fast.Chunk cfg 458 1 :=
  Fast.Band.valid (r:=3) (k:=72) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
