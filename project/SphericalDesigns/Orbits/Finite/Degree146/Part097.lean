import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows291 : Fast.Chunk cfg 291 1 :=
  Fast.Band.valid (r:=2) (k:=6) (s:=1) (by decide +kernel)
theorem rows292 : Fast.Chunk cfg 292 1 :=
  Fast.Band.valid (r:=2) (k:=7) (s:=1) (by decide +kernel)
theorem rows293 : Fast.Chunk cfg 293 1 :=
  Fast.Band.valid (r:=2) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
