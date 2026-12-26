import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows291 : Fast.Chunk cfg 291 1 :=
  Fast.Band.valid (r:=2) (k:=34) (s:=1) (by decide +kernel)
theorem rows292 : Fast.Chunk cfg 292 1 :=
  Fast.Band.valid (r:=2) (k:=35) (s:=1) (by decide +kernel)
theorem rows293 : Fast.Chunk cfg 293 1 :=
  Fast.Band.valid (r:=2) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
