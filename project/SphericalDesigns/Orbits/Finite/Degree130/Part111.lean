import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows333 : Fast.Chunk cfg 333 1 :=
  Fast.Band.valid (r:=2) (k:=82) (s:=1) (by decide +kernel)
theorem rows334 : Fast.Chunk cfg 334 1 :=
  Fast.Band.valid (r:=2) (k:=83) (s:=1) (by decide +kernel)
theorem rows335 : Fast.Chunk cfg 335 1 :=
  Fast.Band.valid (r:=2) (k:=84) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
