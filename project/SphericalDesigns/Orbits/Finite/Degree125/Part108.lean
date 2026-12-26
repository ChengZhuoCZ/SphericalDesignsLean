import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows641 : Fast.Chunk cfg 641 2 :=
  Fast.Band.valid (r:=15) (k:=24) (s:=2) (by decide +kernel)
theorem rows643 : Fast.Chunk cfg 643 2 :=
  Fast.Band.valid (r:=15) (k:=28) (s:=2) (by decide +kernel)
theorem rows645 : Fast.Chunk cfg 645 2 :=
  Fast.Band.valid (r:=15) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
