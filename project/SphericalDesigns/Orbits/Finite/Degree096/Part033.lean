import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows296 : Fast.Chunk cfg 296 3 :=
  Fast.Band.valid (r:=3) (k:=30) (s:=1) (by decide +kernel)
theorem rows299 : Fast.Chunk cfg 299 3 :=
  Fast.Band.valid (r:=3) (k:=33) (s:=1) (by decide +kernel)
theorem rows302 : Fast.Chunk cfg 302 3 :=
  Fast.Band.valid (r:=3) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
