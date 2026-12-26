import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows972 : Fast.Chunk cfg 972 1 :=
  Fast.Band.valid (r:=18) (k:=2) (s:=2) (by decide +kernel)
theorem rows973 : Fast.Chunk cfg 973 1 :=
  Fast.Band.valid (r:=18) (k:=4) (s:=2) (by decide +kernel)
theorem rows974 : Fast.Chunk cfg 974 1 :=
  Fast.Band.valid (r:=18) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
