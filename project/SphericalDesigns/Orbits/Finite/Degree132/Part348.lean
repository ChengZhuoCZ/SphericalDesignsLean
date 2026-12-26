import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1044 : Fast.Chunk cfg 1044 1 :=
  Fast.Band.valid (r:=11) (k:=22) (s:=1) (by decide +kernel)
theorem rows1045 : Fast.Chunk cfg 1045 1 :=
  Fast.Band.valid (r:=11) (k:=23) (s:=1) (by decide +kernel)
theorem rows1046 : Fast.Chunk cfg 1046 1 :=
  Fast.Band.valid (r:=11) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
