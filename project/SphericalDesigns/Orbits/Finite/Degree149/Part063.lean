import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows376 : Fast.Chunk cfg 376 2 :=
  Fast.Band.valid (r:=6) (k:=4) (s:=2) (by decide +kernel)
theorem rows378 : Fast.Chunk cfg 378 2 :=
  Fast.Band.valid (r:=6) (k:=8) (s:=2) (by decide +kernel)
theorem rows380 : Fast.Chunk cfg 380 2 :=
  Fast.Band.valid (r:=6) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
