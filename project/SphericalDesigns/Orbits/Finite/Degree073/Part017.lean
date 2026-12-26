import SphericalDesigns.Orbits.Finite.Degree073.Inputs

namespace SphericalDesigns.Orbits.Degree073
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows318 : Fast.Chunk cfg 318 6 :=
  Fast.Band.valid (r:=12) (k:=14) (s:=2) (by decide +kernel)
theorem rows324 : Fast.Chunk cfg 324 7 :=
  Fast.Band.valid (r:=13) (k:=0) (s:=2) (by decide +kernel)
theorem rows331 : Fast.Chunk cfg 331 4 :=
  Fast.Band.valid (r:=13) (k:=14) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree073
