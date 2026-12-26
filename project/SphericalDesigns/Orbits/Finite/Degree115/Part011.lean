import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows127 : Fast.Chunk cfg 127 4 :=
  Fast.Band.valid (r:=2) (k:=32) (s:=2) (by decide +kernel)
theorem rows131 : Fast.Chunk cfg 131 4 :=
  Fast.Band.valid (r:=2) (k:=40) (s:=2) (by decide +kernel)
theorem rows135 : Fast.Chunk cfg 135 4 :=
  Fast.Band.valid (r:=2) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115
