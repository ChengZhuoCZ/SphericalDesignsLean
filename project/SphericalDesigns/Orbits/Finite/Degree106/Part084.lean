import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows500 : Fast.Chunk cfg 500 2 :=
  Fast.Band.valid (r:=5) (k:=46) (s:=1) (by decide +kernel)
theorem rows502 : Fast.Chunk cfg 502 2 :=
  Fast.Band.valid (r:=5) (k:=48) (s:=1) (by decide +kernel)
theorem rows504 : Fast.Chunk cfg 504 2 :=
  Fast.Band.valid (r:=5) (k:=50) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
