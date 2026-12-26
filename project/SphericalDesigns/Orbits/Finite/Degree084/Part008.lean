import SphericalDesigns.Orbits.Finite.Degree084.Inputs

namespace SphericalDesigns.Orbits.Degree084
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows119 : Fast.Chunk cfg 119 5 :=
  Fast.Band.valid (r:=1) (k:=35) (s:=1) (by decide +kernel)
theorem rows124 : Fast.Chunk cfg 124 5 :=
  Fast.Band.valid (r:=1) (k:=40) (s:=1) (by decide +kernel)
theorem rows129 : Fast.Chunk cfg 129 5 :=
  Fast.Band.valid (r:=1) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree084
