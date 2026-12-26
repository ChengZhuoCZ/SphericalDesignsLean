import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows417 : Fast.Chunk cfg 417 1 :=
  Fast.Band.valid (r:=6) (k:=92) (s:=2) (by decide +kernel)
theorem rows418 : Fast.Chunk cfg 418 1 :=
  Fast.Band.valid (r:=6) (k:=94) (s:=2) (by decide +kernel)
theorem rows419 : Fast.Chunk cfg 419 1 :=
  Fast.Band.valid (r:=6) (k:=96) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
