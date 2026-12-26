import SphericalDesigns.Orbits.Finite.Degree084.Inputs

namespace SphericalDesigns.Orbits.Degree084
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows161 : Fast.Chunk cfg 161 5 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=1) (by decide +kernel)
theorem rows166 : Fast.Chunk cfg 166 5 :=
  Fast.Band.valid (r:=2) (k:=5) (s:=1) (by decide +kernel)
theorem rows171 : Fast.Chunk cfg 171 5 :=
  Fast.Band.valid (r:=2) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree084
