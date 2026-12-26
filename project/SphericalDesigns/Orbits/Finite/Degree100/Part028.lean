import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows248 : Fast.Chunk cfg 248 3 :=
  Fast.Band.valid (r:=2) (k:=57) (s:=1) (by decide +kernel)
theorem rows251 : Fast.Chunk cfg 251 3 :=
  Fast.Band.valid (r:=2) (k:=60) (s:=1) (by decide +kernel)
theorem rows254 : Fast.Chunk cfg 254 3 :=
  Fast.Band.valid (r:=2) (k:=63) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100
