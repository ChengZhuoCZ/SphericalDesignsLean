import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows641 : Fast.Chunk cfg 641 2 :=
  Fast.Band.valid (r:=13) (k:=36) (s:=2) (by decide +kernel)
theorem rows643 : Fast.Chunk cfg 643 2 :=
  Fast.Band.valid (r:=14) (k:=0) (s:=2) (by decide +kernel)
theorem rows645 : Fast.Chunk cfg 645 2 :=
  Fast.Band.valid (r:=14) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
