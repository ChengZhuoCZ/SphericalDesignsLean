import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows972 : Fast.Chunk cfg 972 1 :=
  Fast.Band.valid (r:=12) (k:=25) (s:=1) (by decide +kernel)
theorem rows973 : Fast.Chunk cfg 973 1 :=
  Fast.Band.valid (r:=12) (k:=26) (s:=1) (by decide +kernel)
theorem rows974 : Fast.Chunk cfg 974 1 :=
  Fast.Band.valid (r:=13) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
