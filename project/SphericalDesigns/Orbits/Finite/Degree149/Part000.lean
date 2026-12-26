import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows0 : Fast.Chunk cfg 0 2 :=
  Fast.Band.valid (r:=0) (k:=2) (s:=2) (by decide +kernel)
theorem rows2 : Fast.Chunk cfg 2 2 :=
  Fast.Band.valid (r:=0) (k:=6) (s:=2) (by decide +kernel)
theorem rows4 : Fast.Chunk cfg 4 2 :=
  Fast.Band.valid (r:=0) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
