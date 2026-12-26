import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows366 : Fast.Chunk cfg 366 1 :=
  Fast.Band.valid (r:=2) (k:=101) (s:=1) (by decide +kernel)
theorem rows367 : Fast.Chunk cfg 367 1 :=
  Fast.Band.valid (r:=2) (k:=102) (s:=1) (by decide +kernel)
theorem rows368 : Fast.Chunk cfg 368 1 :=
  Fast.Band.valid (r:=2) (k:=103) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
