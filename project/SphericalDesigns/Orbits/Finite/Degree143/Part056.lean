import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows335 : Fast.Chunk cfg 335 2 :=
  Fast.Band.valid (r:=5) (k:=32) (s:=2) (by decide +kernel)
theorem rows337 : Fast.Chunk cfg 337 2 :=
  Fast.Band.valid (r:=5) (k:=36) (s:=2) (by decide +kernel)
theorem rows339 : Fast.Chunk cfg 339 2 :=
  Fast.Band.valid (r:=5) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
