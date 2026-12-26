import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows473 : Fast.Chunk cfg 473 3 :=
  Fast.Band.valid (r:=11) (k:=24) (s:=2) (by decide +kernel)
theorem rows476 : Fast.Chunk cfg 476 3 :=
  Fast.Band.valid (r:=11) (k:=30) (s:=2) (by decide +kernel)
theorem rows479 : Fast.Chunk cfg 479 3 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
