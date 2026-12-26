import SphericalDesigns.Orbits.Finite.Degree091.Inputs

namespace SphericalDesigns.Orbits.Degree091
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows215 : Fast.Chunk cfg 215 7 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)
theorem rows222 : Fast.Chunk cfg 222 7 :=
  Fast.Band.valid (r:=6) (k:=14) (s:=2) (by decide +kernel)
theorem rows229 : Fast.Chunk cfg 229 7 :=
  Fast.Band.valid (r:=6) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree091
