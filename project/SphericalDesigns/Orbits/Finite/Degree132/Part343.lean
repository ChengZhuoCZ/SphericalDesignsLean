import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1029 : Fast.Chunk cfg 1029 1 :=
  Fast.Band.valid (r:=11) (k:=7) (s:=1) (by decide +kernel)
theorem rows1030 : Fast.Chunk cfg 1030 1 :=
  Fast.Band.valid (r:=11) (k:=8) (s:=1) (by decide +kernel)
theorem rows1031 : Fast.Chunk cfg 1031 1 :=
  Fast.Band.valid (r:=11) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
