import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows381 : Fast.Chunk cfg 381 1 :=
  Fast.Band.valid (r:=3) (k:=7) (s:=1) (by decide +kernel)
theorem rows382 : Fast.Chunk cfg 382 1 :=
  Fast.Band.valid (r:=3) (k:=8) (s:=1) (by decide +kernel)
theorem rows383 : Fast.Chunk cfg 383 1 :=
  Fast.Band.valid (r:=3) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
