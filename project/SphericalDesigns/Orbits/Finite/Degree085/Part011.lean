import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows157 : Fast.Chunk cfg 157 2 :=
  Fast.Band.valid (r:=3) (k:=70) (s:=2) (by decide +kernel)
theorem rows159 : Fast.Chunk cfg 159 5 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=2) (by decide +kernel)
theorem rows164 : Fast.Chunk cfg 164 5 :=
  Fast.Band.valid (r:=4) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
