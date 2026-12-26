import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows514 : Fast.Chunk cfg 514 3 :=
  Fast.Band.valid (r:=7) (k:=18) (s:=1) (by decide +kernel)
theorem rows517 : Fast.Chunk cfg 517 3 :=
  Fast.Band.valid (r:=7) (k:=21) (s:=1) (by decide +kernel)
theorem rows520 : Fast.Chunk cfg 520 3 :=
  Fast.Band.valid (r:=7) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
