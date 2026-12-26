import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows132 : Fast.Chunk cfg 132 1 :=
  Fast.Band.valid (r:=2) (k:=26) (s:=2) (by decide +kernel)
theorem rows133 : Fast.Chunk cfg 133 1 :=
  Fast.Band.valid (r:=2) (k:=28) (s:=2) (by decide +kernel)
theorem rows134 : Fast.Chunk cfg 134 1 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
