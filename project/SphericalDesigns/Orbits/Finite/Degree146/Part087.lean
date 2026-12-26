import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows261 : Fast.Chunk cfg 261 1 :=
  Fast.Band.valid (r:=1) (k:=115) (s:=1) (by decide +kernel)
theorem rows262 : Fast.Chunk cfg 262 1 :=
  Fast.Band.valid (r:=1) (k:=116) (s:=1) (by decide +kernel)
theorem rows263 : Fast.Chunk cfg 263 1 :=
  Fast.Band.valid (r:=1) (k:=117) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
