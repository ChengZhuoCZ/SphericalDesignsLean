import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows453 : Fast.Chunk cfg 453 2 :=
  Fast.Band.valid (r:=8) (k:=68) (s:=2) (by decide +kernel)
theorem rows455 : Fast.Chunk cfg 455 2 :=
  Fast.Band.valid (r:=8) (k:=72) (s:=2) (by decide +kernel)
theorem rows457 : Fast.Chunk cfg 457 1 :=
  Fast.Band.valid (r:=8) (k:=76) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
