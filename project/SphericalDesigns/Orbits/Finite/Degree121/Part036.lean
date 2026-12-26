import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows108 : Fast.Chunk cfg 108 1 :=
  Fast.Band.valid (r:=1) (k:=96) (s:=2) (by decide +kernel)
theorem rows109 : Fast.Chunk cfg 109 1 :=
  Fast.Band.valid (r:=1) (k:=98) (s:=2) (by decide +kernel)
theorem rows110 : Fast.Chunk cfg 110 1 :=
  Fast.Band.valid (r:=1) (k:=100) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
