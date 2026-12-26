import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1113 : Fast.Chunk cfg 1113 1 :=
  Fast.Band.valid (r:=13) (k:=9) (s:=1) (by decide +kernel)
theorem rows1114 : Fast.Chunk cfg 1114 1 :=
  Fast.Band.valid (r:=13) (k:=10) (s:=1) (by decide +kernel)
theorem rows1115 : Fast.Chunk cfg 1115 1 :=
  Fast.Band.valid (r:=13) (k:=11) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
