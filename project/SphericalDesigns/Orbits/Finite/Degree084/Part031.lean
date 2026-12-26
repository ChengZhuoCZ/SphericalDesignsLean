import SphericalDesigns.Orbits.Finite.Degree084.Inputs

namespace SphericalDesigns.Orbits.Degree084
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows451 : Fast.Chunk cfg 451 4 :=
  Fast.Band.valid (r:=7) (k:=25) (s:=1) (by decide +kernel)
theorem rows455 : Fast.Chunk cfg 455 5 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=1) (by decide +kernel)
theorem rows460 : Fast.Chunk cfg 460 5 :=
  Fast.Band.valid (r:=8) (k:=5) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree084
