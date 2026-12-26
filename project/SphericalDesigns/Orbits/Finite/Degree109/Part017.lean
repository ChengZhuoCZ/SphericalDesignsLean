import SphericalDesigns.Orbits.Finite.Degree109.Inputs

namespace SphericalDesigns.Orbits.Degree109
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows254 : Fast.Chunk cfg 254 5 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)
theorem rows259 : Fast.Chunk cfg 259 5 :=
  Fast.Band.valid (r:=6) (k:=10) (s:=2) (by decide +kernel)
theorem rows264 : Fast.Chunk cfg 264 5 :=
  Fast.Band.valid (r:=6) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree109
