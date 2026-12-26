import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1122 : Fast.Chunk cfg 1122 1 :=
  Fast.Band.valid (r:=11) (k:=12) (s:=1) (by decide +kernel)
theorem rows1123 : Fast.Chunk cfg 1123 1 :=
  Fast.Band.valid (r:=11) (k:=13) (s:=1) (by decide +kernel)
theorem rows1124 : Fast.Chunk cfg 1124 1 :=
  Fast.Band.valid (r:=11) (k:=14) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
