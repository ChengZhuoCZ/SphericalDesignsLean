import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows382 : Fast.Chunk cfg 382 2 :=
  Fast.Band.valid (r:=3) (k:=50) (s:=1) (by decide +kernel)
theorem rows384 : Fast.Chunk cfg 384 2 :=
  Fast.Band.valid (r:=3) (k:=52) (s:=1) (by decide +kernel)
theorem rows386 : Fast.Chunk cfg 386 2 :=
  Fast.Band.valid (r:=3) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
