import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows458 : Fast.Chunk cfg 458 2 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=2) (by decide +kernel)
theorem rows460 : Fast.Chunk cfg 460 2 :=
  Fast.Band.valid (r:=9) (k:=4) (s:=2) (by decide +kernel)
theorem rows462 : Fast.Chunk cfg 462 2 :=
  Fast.Band.valid (r:=9) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
