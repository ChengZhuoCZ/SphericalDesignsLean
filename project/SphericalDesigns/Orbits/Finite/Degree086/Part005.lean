import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows60 : Fast.Chunk cfg 60 4 :=
  Fast.Band.valid (r:=0) (k:=61) (s:=1) (by decide +kernel)
theorem rows64 : Fast.Chunk cfg 64 4 :=
  Fast.Band.valid (r:=0) (k:=65) (s:=1) (by decide +kernel)
theorem rows68 : Fast.Chunk cfg 68 4 :=
  Fast.Band.valid (r:=0) (k:=69) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
