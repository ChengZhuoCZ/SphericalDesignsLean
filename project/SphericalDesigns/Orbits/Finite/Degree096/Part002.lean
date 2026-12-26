import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows18 : Fast.Chunk cfg 18 3 :=
  Fast.Band.valid (r:=0) (k:=19) (s:=1) (by decide +kernel)
theorem rows21 : Fast.Chunk cfg 21 3 :=
  Fast.Band.valid (r:=0) (k:=22) (s:=1) (by decide +kernel)
theorem rows24 : Fast.Chunk cfg 24 3 :=
  Fast.Band.valid (r:=0) (k:=25) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
