import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows207 : Fast.Chunk cfg 207 1 :=
  Fast.Band.valid (r:=3) (k:=62) (s:=2) (by decide +kernel)
theorem rows208 : Fast.Chunk cfg 208 1 :=
  Fast.Band.valid (r:=3) (k:=64) (s:=2) (by decide +kernel)
theorem rows209 : Fast.Chunk cfg 209 1 :=
  Fast.Band.valid (r:=3) (k:=66) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
