import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows346 : Fast.Chunk cfg 346 3 :=
  Fast.Band.valid (r:=4) (k:=15) (s:=1) (by decide +kernel)
theorem rows349 : Fast.Chunk cfg 349 3 :=
  Fast.Band.valid (r:=4) (k:=18) (s:=1) (by decide +kernel)
theorem rows352 : Fast.Chunk cfg 352 3 :=
  Fast.Band.valid (r:=4) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
