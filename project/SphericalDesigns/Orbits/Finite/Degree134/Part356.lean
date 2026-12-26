import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1068 : Fast.Chunk cfg 1068 1 :=
  Fast.Band.valid (r:=11) (k:=24) (s:=1) (by decide +kernel)
theorem rows1069 : Fast.Chunk cfg 1069 1 :=
  Fast.Band.valid (r:=11) (k:=25) (s:=1) (by decide +kernel)
theorem rows1070 : Fast.Chunk cfg 1070 1 :=
  Fast.Band.valid (r:=11) (k:=26) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
