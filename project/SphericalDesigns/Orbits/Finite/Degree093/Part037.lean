import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows325 : Fast.Chunk cfg 325 3 :=
  Fast.Band.valid (r:=8) (k:=12) (s:=2) (by decide +kernel)
theorem rows328 : Fast.Chunk cfg 328 3 :=
  Fast.Band.valid (r:=8) (k:=18) (s:=2) (by decide +kernel)
theorem rows331 : Fast.Chunk cfg 331 3 :=
  Fast.Band.valid (r:=8) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
