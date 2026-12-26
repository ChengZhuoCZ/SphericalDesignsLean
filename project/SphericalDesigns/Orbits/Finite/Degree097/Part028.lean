import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows248 : Fast.Chunk cfg 248 3 :=
  Fast.Band.valid (r:=5) (k:=48) (s:=2) (by decide +kernel)
theorem rows251 : Fast.Chunk cfg 251 3 :=
  Fast.Band.valid (r:=5) (k:=54) (s:=2) (by decide +kernel)
theorem rows254 : Fast.Chunk cfg 254 3 :=
  Fast.Band.valid (r:=5) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
