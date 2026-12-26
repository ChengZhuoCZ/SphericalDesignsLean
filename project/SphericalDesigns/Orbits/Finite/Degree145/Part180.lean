import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows540 : Fast.Chunk cfg 540 1 :=
  Fast.Band.valid (r:=8) (k:=26) (s:=2) (by decide +kernel)
theorem rows541 : Fast.Chunk cfg 541 1 :=
  Fast.Band.valid (r:=8) (k:=28) (s:=2) (by decide +kernel)
theorem rows542 : Fast.Chunk cfg 542 1 :=
  Fast.Band.valid (r:=8) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
