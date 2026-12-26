import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows506 : Fast.Chunk cfg 506 3 :=
  Fast.Band.valid (r:=9) (k:=12) (s:=1) (by decide +kernel)
theorem rows509 : Fast.Chunk cfg 509 4 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=1) (by decide +kernel)
theorem rows513 : Fast.Chunk cfg 513 3 :=
  Fast.Band.valid (r:=10) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
