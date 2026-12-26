import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows366 : Fast.Chunk cfg 366 1 :=
  Fast.Band.valid (r:=2) (k:=81) (s:=1) (by decide +kernel)
theorem rows367 : Fast.Chunk cfg 367 1 :=
  Fast.Band.valid (r:=2) (k:=82) (s:=1) (by decide +kernel)
theorem rows368 : Fast.Chunk cfg 368 1 :=
  Fast.Band.valid (r:=2) (k:=83) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
