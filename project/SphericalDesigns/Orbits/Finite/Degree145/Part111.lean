import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows333 : Fast.Chunk cfg 333 1 :=
  Fast.Band.valid (r:=4) (k:=108) (s:=2) (by decide +kernel)
theorem rows334 : Fast.Chunk cfg 334 1 :=
  Fast.Band.valid (r:=4) (k:=110) (s:=2) (by decide +kernel)
theorem rows335 : Fast.Chunk cfg 335 1 :=
  Fast.Band.valid (r:=4) (k:=112) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
