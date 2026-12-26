import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows972 : Fast.Chunk cfg 972 1 :=
  Fast.Band.valid (r:=10) (k:=33) (s:=1) (by decide +kernel)
theorem rows973 : Fast.Chunk cfg 973 1 :=
  Fast.Band.valid (r:=10) (k:=34) (s:=1) (by decide +kernel)
theorem rows974 : Fast.Chunk cfg 974 1 :=
  Fast.Band.valid (r:=10) (k:=35) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
