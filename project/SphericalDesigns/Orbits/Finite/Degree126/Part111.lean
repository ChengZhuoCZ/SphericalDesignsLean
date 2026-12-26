import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows333 : Fast.Chunk cfg 333 1 :=
  Fast.Band.valid (r:=2) (k:=88) (s:=1) (by decide +kernel)
theorem rows334 : Fast.Chunk cfg 334 1 :=
  Fast.Band.valid (r:=2) (k:=89) (s:=1) (by decide +kernel)
theorem rows335 : Fast.Chunk cfg 335 1 :=
  Fast.Band.valid (r:=2) (k:=90) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
