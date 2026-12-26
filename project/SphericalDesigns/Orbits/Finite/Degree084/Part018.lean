import SphericalDesigns.Orbits.Finite.Degree084.Inputs

namespace SphericalDesigns.Orbits.Degree084
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows265 : Fast.Chunk cfg 265 5 :=
  Fast.Band.valid (r:=3) (k:=35) (s:=1) (by decide +kernel)
theorem rows270 : Fast.Chunk cfg 270 5 :=
  Fast.Band.valid (r:=3) (k:=40) (s:=1) (by decide +kernel)
theorem rows275 : Fast.Chunk cfg 275 5 :=
  Fast.Band.valid (r:=3) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree084
