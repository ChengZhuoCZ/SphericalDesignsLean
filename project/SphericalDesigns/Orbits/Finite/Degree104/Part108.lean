import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows641 : Fast.Chunk cfg 641 2 :=
  Fast.Band.valid (r:=8) (k:=26) (s:=1) (by decide +kernel)
theorem rows643 : Fast.Chunk cfg 643 2 :=
  Fast.Band.valid (r:=8) (k:=28) (s:=1) (by decide +kernel)
theorem rows645 : Fast.Chunk cfg 645 2 :=
  Fast.Band.valid (r:=8) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104
