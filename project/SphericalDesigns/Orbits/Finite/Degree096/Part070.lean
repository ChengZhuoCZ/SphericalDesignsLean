import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows621 : Fast.Chunk cfg 621 3 :=
  Fast.Band.valid (r:=10) (k:=12) (s:=1) (by decide +kernel)
theorem rows624 : Fast.Chunk cfg 624 2 :=
  Fast.Band.valid (r:=10) (k:=15) (s:=1) (by decide +kernel)
theorem rows626 : Fast.Chunk cfg 626 3 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
