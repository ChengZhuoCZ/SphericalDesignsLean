import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows957 : Fast.Chunk cfg 957 1 :=
  Fast.Band.valid (r:=16) (k:=60) (s:=2) (by decide +kernel)
theorem rows958 : Fast.Chunk cfg 958 1 :=
  Fast.Band.valid (r:=16) (k:=62) (s:=2) (by decide +kernel)
theorem rows959 : Fast.Chunk cfg 959 1 :=
  Fast.Band.valid (r:=16) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
