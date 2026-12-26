import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows514 : Fast.Chunk cfg 514 3 :=
  Fast.Band.valid (r:=16) (k:=6) (s:=2) (by decide +kernel)
theorem rows517 : Fast.Chunk cfg 517 3 :=
  Fast.Band.valid (r:=16) (k:=12) (s:=2) (by decide +kernel)
theorem rows520 : Fast.Chunk cfg 520 3 :=
  Fast.Band.valid (r:=16) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
