import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows258 : Fast.Chunk cfg 258 1 :=
  Fast.Band.valid (r:=2) (k:=1) (s:=1) (by decide +kernel)
theorem rows259 : Fast.Chunk cfg 259 1 :=
  Fast.Band.valid (r:=2) (k:=2) (s:=1) (by decide +kernel)
theorem rows260 : Fast.Chunk cfg 260 1 :=
  Fast.Band.valid (r:=2) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
