import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows606 : Fast.Chunk cfg 606 1 :=
  Fast.Band.valid (r:=5) (k:=22) (s:=1) (by decide +kernel)
theorem rows607 : Fast.Chunk cfg 607 1 :=
  Fast.Band.valid (r:=5) (k:=23) (s:=1) (by decide +kernel)
theorem rows608 : Fast.Chunk cfg 608 1 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
