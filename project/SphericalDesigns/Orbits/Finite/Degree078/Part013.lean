import SphericalDesigns.Orbits.Finite.Degree078.Inputs

namespace SphericalDesigns.Orbits.Degree078
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows262 : Fast.Chunk cfg 262 7 :=
  Fast.Band.valid (r:=4) (k:=7) (s:=1) (by decide +kernel)
theorem rows269 : Fast.Chunk cfg 269 7 :=
  Fast.Band.valid (r:=4) (k:=14) (s:=1) (by decide +kernel)
theorem rows276 : Fast.Chunk cfg 276 7 :=
  Fast.Band.valid (r:=4) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree078
