import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows690 : Fast.Chunk cfg 690 1 :=
  Fast.Band.valid (r:=6) (k:=13) (s:=1) (by decide +kernel)
theorem rows691 : Fast.Chunk cfg 691 1 :=
  Fast.Band.valid (r:=6) (k:=14) (s:=1) (by decide +kernel)
theorem rows692 : Fast.Chunk cfg 692 1 :=
  Fast.Band.valid (r:=6) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
