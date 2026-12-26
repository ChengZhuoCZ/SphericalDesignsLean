import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows260 : Fast.Chunk cfg 260 2 :=
  Fast.Band.valid (r:=5) (k:=32) (s:=2) (by decide +kernel)
theorem rows262 : Fast.Chunk cfg 262 2 :=
  Fast.Band.valid (r:=5) (k:=36) (s:=2) (by decide +kernel)
theorem rows264 : Fast.Chunk cfg 264 2 :=
  Fast.Band.valid (r:=5) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
