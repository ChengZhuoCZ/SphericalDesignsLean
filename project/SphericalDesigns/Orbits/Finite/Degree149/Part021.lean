import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows126 : Fast.Chunk cfg 126 2 :=
  Fast.Band.valid (r:=1) (k:=104) (s:=2) (by decide +kernel)
theorem rows128 : Fast.Chunk cfg 128 2 :=
  Fast.Band.valid (r:=1) (k:=108) (s:=2) (by decide +kernel)
theorem rows130 : Fast.Chunk cfg 130 2 :=
  Fast.Band.valid (r:=1) (k:=112) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
