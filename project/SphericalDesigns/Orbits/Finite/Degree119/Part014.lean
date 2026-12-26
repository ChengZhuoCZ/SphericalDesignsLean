import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows164 : Fast.Chunk cfg 164 4 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)
theorem rows168 : Fast.Chunk cfg 168 4 :=
  Fast.Band.valid (r:=3) (k:=8) (s:=2) (by decide +kernel)
theorem rows172 : Fast.Chunk cfg 172 4 :=
  Fast.Band.valid (r:=3) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119
