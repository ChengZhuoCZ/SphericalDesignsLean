import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows972 : Fast.Chunk cfg 972 1 :=
  Fast.Band.valid (r:=11) (k:=16) (s:=1) (by decide +kernel)
theorem rows973 : Fast.Chunk cfg 973 1 :=
  Fast.Band.valid (r:=11) (k:=17) (s:=1) (by decide +kernel)
theorem rows974 : Fast.Chunk cfg 974 1 :=
  Fast.Band.valid (r:=11) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
