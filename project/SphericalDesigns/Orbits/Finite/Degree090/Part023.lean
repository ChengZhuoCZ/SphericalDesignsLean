import SphericalDesigns.Orbits.Finite.Degree090.Inputs

namespace SphericalDesigns.Orbits.Degree090
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows333 : Fast.Chunk cfg 333 5 :=
  Fast.Band.valid (r:=4) (k:=30) (s:=1) (by decide +kernel)
theorem rows338 : Fast.Chunk cfg 338 5 :=
  Fast.Band.valid (r:=4) (k:=35) (s:=1) (by decide +kernel)
theorem rows343 : Fast.Chunk cfg 343 5 :=
  Fast.Band.valid (r:=4) (k:=40) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree090
