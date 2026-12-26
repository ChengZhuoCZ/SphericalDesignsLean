import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows461 : Fast.Chunk cfg 461 3 :=
  Fast.Band.valid (r:=6) (k:=12) (s:=1) (by decide +kernel)
theorem rows464 : Fast.Chunk cfg 464 3 :=
  Fast.Band.valid (r:=6) (k:=15) (s:=1) (by decide +kernel)
theorem rows467 : Fast.Chunk cfg 467 3 :=
  Fast.Band.valid (r:=6) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
