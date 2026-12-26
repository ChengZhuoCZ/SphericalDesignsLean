import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows291 : Fast.Chunk cfg 291 1 :=
  Fast.Band.valid (r:=2) (k:=26) (s:=1) (by decide +kernel)
theorem rows292 : Fast.Chunk cfg 292 1 :=
  Fast.Band.valid (r:=2) (k:=27) (s:=1) (by decide +kernel)
theorem rows293 : Fast.Chunk cfg 293 1 :=
  Fast.Band.valid (r:=2) (k:=28) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
