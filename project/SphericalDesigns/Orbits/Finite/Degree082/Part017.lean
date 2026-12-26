import SphericalDesigns.Orbits.Finite.Degree082.Inputs

namespace SphericalDesigns.Orbits.Degree082
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows249 : Fast.Chunk cfg 249 5 :=
  Fast.Band.valid (r:=3) (k:=25) (s:=1) (by decide +kernel)
theorem rows254 : Fast.Chunk cfg 254 5 :=
  Fast.Band.valid (r:=3) (k:=30) (s:=1) (by decide +kernel)
theorem rows259 : Fast.Chunk cfg 259 5 :=
  Fast.Band.valid (r:=3) (k:=35) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree082
