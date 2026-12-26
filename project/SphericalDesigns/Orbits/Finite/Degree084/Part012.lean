import SphericalDesigns.Orbits.Finite.Degree084.Inputs

namespace SphericalDesigns.Orbits.Degree084
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows176 : Fast.Chunk cfg 176 5 :=
  Fast.Band.valid (r:=2) (k:=15) (s:=1) (by decide +kernel)
theorem rows181 : Fast.Chunk cfg 181 5 :=
  Fast.Band.valid (r:=2) (k:=20) (s:=1) (by decide +kernel)
theorem rows186 : Fast.Chunk cfg 186 5 :=
  Fast.Band.valid (r:=2) (k:=25) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree084
