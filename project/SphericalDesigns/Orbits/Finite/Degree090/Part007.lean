import SphericalDesigns.Orbits.Finite.Degree090.Inputs

namespace SphericalDesigns.Orbits.Degree090
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows105 : Fast.Chunk cfg 105 5 :=
  Fast.Band.valid (r:=1) (k:=15) (s:=1) (by decide +kernel)
theorem rows110 : Fast.Chunk cfg 110 5 :=
  Fast.Band.valid (r:=1) (k:=20) (s:=1) (by decide +kernel)
theorem rows115 : Fast.Chunk cfg 115 5 :=
  Fast.Band.valid (r:=1) (k:=25) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree090
