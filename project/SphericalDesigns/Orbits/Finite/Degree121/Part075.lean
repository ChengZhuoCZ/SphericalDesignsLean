import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows225 : Fast.Chunk cfg 225 1 :=
  Fast.Band.valid (r:=3) (k:=98) (s:=2) (by decide +kernel)
theorem rows226 : Fast.Chunk cfg 226 1 :=
  Fast.Band.valid (r:=3) (k:=100) (s:=2) (by decide +kernel)
theorem rows227 : Fast.Chunk cfg 227 1 :=
  Fast.Band.valid (r:=3) (k:=102) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
