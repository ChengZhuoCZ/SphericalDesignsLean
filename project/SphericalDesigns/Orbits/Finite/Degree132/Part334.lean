import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1002 : Fast.Chunk cfg 1002 1 :=
  Fast.Band.valid (r:=10) (k:=33) (s:=1) (by decide +kernel)
theorem rows1003 : Fast.Chunk cfg 1003 1 :=
  Fast.Band.valid (r:=10) (k:=34) (s:=1) (by decide +kernel)
theorem rows1004 : Fast.Chunk cfg 1004 1 :=
  Fast.Band.valid (r:=10) (k:=35) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
