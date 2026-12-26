import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows411 : Fast.Chunk cfg 411 1 :=
  Fast.Band.valid (r:=3) (k:=37) (s:=1) (by decide +kernel)
theorem rows412 : Fast.Chunk cfg 412 1 :=
  Fast.Band.valid (r:=3) (k:=38) (s:=1) (by decide +kernel)
theorem rows413 : Fast.Chunk cfg 413 1 :=
  Fast.Band.valid (r:=3) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
