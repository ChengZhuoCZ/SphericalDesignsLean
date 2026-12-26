import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows240 : Fast.Chunk cfg 240 3 :=
  Fast.Band.valid (r:=2) (k:=63) (s:=1) (by decide +kernel)
theorem rows243 : Fast.Chunk cfg 243 3 :=
  Fast.Band.valid (r:=2) (k:=66) (s:=1) (by decide +kernel)
theorem rows246 : Fast.Chunk cfg 246 3 :=
  Fast.Band.valid (r:=2) (k:=69) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
