import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows366 : Fast.Chunk cfg 366 1 :=
  Fast.Band.valid (r:=2) (k:=95) (s:=1) (by decide +kernel)
theorem rows367 : Fast.Chunk cfg 367 1 :=
  Fast.Band.valid (r:=2) (k:=96) (s:=1) (by decide +kernel)
theorem rows368 : Fast.Chunk cfg 368 1 :=
  Fast.Band.valid (r:=2) (k:=97) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
