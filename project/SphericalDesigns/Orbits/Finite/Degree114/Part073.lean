import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows435 : Fast.Chunk cfg 435 2 :=
  Fast.Band.valid (r:=4) (k:=24) (s:=1) (by decide +kernel)
theorem rows437 : Fast.Chunk cfg 437 2 :=
  Fast.Band.valid (r:=4) (k:=26) (s:=1) (by decide +kernel)
theorem rows439 : Fast.Chunk cfg 439 2 :=
  Fast.Band.valid (r:=4) (k:=28) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
