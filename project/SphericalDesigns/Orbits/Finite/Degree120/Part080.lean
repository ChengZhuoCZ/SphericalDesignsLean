import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows477 : Fast.Chunk cfg 477 2 :=
  Fast.Band.valid (r:=4) (k:=54) (s:=1) (by decide +kernel)
theorem rows479 : Fast.Chunk cfg 479 2 :=
  Fast.Band.valid (r:=4) (k:=56) (s:=1) (by decide +kernel)
theorem rows481 : Fast.Chunk cfg 481 2 :=
  Fast.Band.valid (r:=4) (k:=58) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
