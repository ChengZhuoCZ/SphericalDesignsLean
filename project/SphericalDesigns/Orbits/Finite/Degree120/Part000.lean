import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows0 : Fast.Chunk cfg 0 2 :=
  Fast.Band.valid (r:=0) (k:=1) (s:=1) (by decide +kernel)
theorem rows2 : Fast.Chunk cfg 2 2 :=
  Fast.Band.valid (r:=0) (k:=3) (s:=1) (by decide +kernel)
theorem rows4 : Fast.Chunk cfg 4 2 :=
  Fast.Band.valid (r:=0) (k:=5) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
