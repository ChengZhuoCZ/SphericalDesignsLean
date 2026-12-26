import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1143 : Fast.Chunk cfg 1143 1 :=
  Fast.Band.valid (r:=14) (k:=10) (s:=1) (by decide +kernel)
theorem rows1144 : Fast.Chunk cfg 1144 1 :=
  Fast.Band.valid (r:=14) (k:=11) (s:=1) (by decide +kernel)
theorem rows1145 : Fast.Chunk cfg 1145 1 :=
  Fast.Band.valid (r:=14) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
