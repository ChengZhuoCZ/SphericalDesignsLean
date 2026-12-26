import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows45 : Fast.Chunk cfg 45 3 :=
  Fast.Band.valid (r:=0) (k:=46) (s:=1) (by decide +kernel)
theorem rows48 : Fast.Chunk cfg 48 3 :=
  Fast.Band.valid (r:=0) (k:=49) (s:=1) (by decide +kernel)
theorem rows51 : Fast.Chunk cfg 51 3 :=
  Fast.Band.valid (r:=0) (k:=52) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
