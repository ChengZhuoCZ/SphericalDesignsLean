import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows471 : Fast.Chunk cfg 471 2 :=
  Fast.Band.valid (r:=4) (k:=60) (s:=1) (by decide +kernel)
theorem rows473 : Fast.Chunk cfg 473 2 :=
  Fast.Band.valid (r:=4) (k:=62) (s:=1) (by decide +kernel)
theorem rows475 : Fast.Chunk cfg 475 2 :=
  Fast.Band.valid (r:=4) (k:=64) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
