import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows617 : Fast.Chunk cfg 617 2 :=
  Fast.Band.valid (r:=8) (k:=2) (s:=1) (by decide +kernel)
theorem rows619 : Fast.Chunk cfg 619 2 :=
  Fast.Band.valid (r:=8) (k:=4) (s:=1) (by decide +kernel)
theorem rows621 : Fast.Chunk cfg 621 2 :=
  Fast.Band.valid (r:=8) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104
