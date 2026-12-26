import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows364 : Fast.Chunk cfg 364 3 :=
  Fast.Band.valid (r:=4) (k:=33) (s:=1) (by decide +kernel)
theorem rows367 : Fast.Chunk cfg 367 3 :=
  Fast.Band.valid (r:=4) (k:=36) (s:=1) (by decide +kernel)
theorem rows370 : Fast.Chunk cfg 370 3 :=
  Fast.Band.valid (r:=4) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
