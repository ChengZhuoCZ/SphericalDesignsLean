import SphericalDesigns.Orbits.Finite.Degree109.Inputs

namespace SphericalDesigns.Orbits.Degree109
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows149 : Fast.Chunk cfg 149 5 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)
theorem rows154 : Fast.Chunk cfg 154 5 :=
  Fast.Band.valid (r:=3) (k:=10) (s:=2) (by decide +kernel)
theorem rows159 : Fast.Chunk cfg 159 5 :=
  Fast.Band.valid (r:=3) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree109
