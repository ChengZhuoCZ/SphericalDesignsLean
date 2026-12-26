import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows418 : Fast.Chunk cfg 418 1 :=
  Fast.Band.valid (r:=6) (k:=88) (s:=2) (by decide +kernel)
theorem rows419 : Fast.Chunk cfg 419 2 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=2) (by decide +kernel)
theorem rows421 : Fast.Chunk cfg 421 2 :=
  Fast.Band.valid (r:=7) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
