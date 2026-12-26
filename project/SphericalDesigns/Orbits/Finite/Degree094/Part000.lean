import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows0 : Fast.Chunk cfg 0 3 :=
  Fast.Band.valid (r:=0) (k:=1) (s:=1) (by decide +kernel)
theorem rows3 : Fast.Chunk cfg 3 3 :=
  Fast.Band.valid (r:=0) (k:=4) (s:=1) (by decide +kernel)
theorem rows6 : Fast.Chunk cfg 6 3 :=
  Fast.Band.valid (r:=0) (k:=7) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
