import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1071 : Fast.Chunk cfg 1071 1 :=
  Fast.Band.valid (r:=12) (k:=4) (s:=1) (by decide +kernel)
theorem rows1072 : Fast.Chunk cfg 1072 1 :=
  Fast.Band.valid (r:=12) (k:=5) (s:=1) (by decide +kernel)
theorem rows1073 : Fast.Chunk cfg 1073 1 :=
  Fast.Band.valid (r:=12) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
