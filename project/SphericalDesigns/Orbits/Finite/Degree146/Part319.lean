import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows957 : Fast.Chunk cfg 957 1 :=
  Fast.Band.valid (r:=8) (k:=6) (s:=1) (by decide +kernel)
theorem rows958 : Fast.Chunk cfg 958 1 :=
  Fast.Band.valid (r:=8) (k:=7) (s:=1) (by decide +kernel)
theorem rows959 : Fast.Chunk cfg 959 1 :=
  Fast.Band.valid (r:=8) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
