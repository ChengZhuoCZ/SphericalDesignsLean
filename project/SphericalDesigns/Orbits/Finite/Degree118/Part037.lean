import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows222 : Fast.Chunk cfg 222 2 :=
  Fast.Band.valid (r:=1) (k:=104) (s:=1) (by decide +kernel)
theorem rows224 : Fast.Chunk cfg 224 2 :=
  Fast.Band.valid (r:=1) (k:=106) (s:=1) (by decide +kernel)
theorem rows226 : Fast.Chunk cfg 226 1 :=
  Fast.Band.valid (r:=1) (k:=108) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
