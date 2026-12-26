import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows162 : Fast.Chunk cfg 162 1 :=
  Fast.Band.valid (r:=2) (k:=86) (s:=2) (by decide +kernel)
theorem rows163 : Fast.Chunk cfg 163 1 :=
  Fast.Band.valid (r:=2) (k:=88) (s:=2) (by decide +kernel)
theorem rows164 : Fast.Chunk cfg 164 1 :=
  Fast.Band.valid (r:=2) (k:=90) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
