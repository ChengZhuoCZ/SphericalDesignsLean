import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows346 : Fast.Chunk cfg 346 3 :=
  Fast.Band.valid (r:=4) (k:=3) (s:=1) (by decide +kernel)
theorem rows349 : Fast.Chunk cfg 349 3 :=
  Fast.Band.valid (r:=4) (k:=6) (s:=1) (by decide +kernel)
theorem rows352 : Fast.Chunk cfg 352 3 :=
  Fast.Band.valid (r:=4) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100
