import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows237 : Fast.Chunk cfg 237 1 :=
  Fast.Band.valid (r:=1) (k:=107) (s:=1) (by decide +kernel)
theorem rows238 : Fast.Chunk cfg 238 1 :=
  Fast.Band.valid (r:=1) (k:=108) (s:=1) (by decide +kernel)
theorem rows239 : Fast.Chunk cfg 239 1 :=
  Fast.Band.valid (r:=1) (k:=109) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
