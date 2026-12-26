import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows308 : Fast.Chunk cfg 308 3 :=
  Fast.Band.valid (r:=5) (k:=78) (s:=2) (by decide +kernel)
theorem rows311 : Fast.Chunk cfg 311 3 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)
theorem rows314 : Fast.Chunk cfg 314 3 :=
  Fast.Band.valid (r:=6) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123
