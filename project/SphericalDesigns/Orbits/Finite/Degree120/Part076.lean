import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows453 : Fast.Chunk cfg 453 2 :=
  Fast.Band.valid (r:=4) (k:=30) (s:=1) (by decide +kernel)
theorem rows455 : Fast.Chunk cfg 455 2 :=
  Fast.Band.valid (r:=4) (k:=32) (s:=1) (by decide +kernel)
theorem rows457 : Fast.Chunk cfg 457 2 :=
  Fast.Band.valid (r:=4) (k:=34) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
