import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows472 : Fast.Chunk cfg 472 2 :=
  Fast.Band.valid (r:=18) (k:=10) (s:=2) (by decide +kernel)
theorem rows474 : Fast.Chunk cfg 474 5 :=
  Fast.Band.valid (r:=19) (k:=0) (s:=2) (by decide +kernel)
theorem rows479 : Fast.Chunk cfg 479 3 :=
  Fast.Band.valid (r:=20) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
