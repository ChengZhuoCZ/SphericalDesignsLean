import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows452 : Fast.Chunk cfg 452 3 :=
  Fast.Band.valid (r:=6) (k:=3) (s:=1) (by decide +kernel)
theorem rows455 : Fast.Chunk cfg 455 3 :=
  Fast.Band.valid (r:=6) (k:=6) (s:=1) (by decide +kernel)
theorem rows458 : Fast.Chunk cfg 458 3 :=
  Fast.Band.valid (r:=6) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
