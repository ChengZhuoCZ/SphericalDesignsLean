import SphericalDesigns.Orbits.Finite.Degree095.Inputs

namespace SphericalDesigns.Orbits.Degree095
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows257 : Fast.Chunk cfg 257 6 :=
  Fast.Band.valid (r:=7) (k:=12) (s:=2) (by decide +kernel)
theorem rows263 : Fast.Chunk cfg 263 6 :=
  Fast.Band.valid (r:=7) (k:=24) (s:=2) (by decide +kernel)
theorem rows269 : Fast.Chunk cfg 269 2 :=
  Fast.Band.valid (r:=7) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree095
