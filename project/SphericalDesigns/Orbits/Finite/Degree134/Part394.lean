import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1182 : Fast.Chunk cfg 1182 1 :=
  Fast.Band.valid (r:=14) (k:=21) (s:=1) (by decide +kernel)
theorem rows1183 : Fast.Chunk cfg 1183 1 :=
  Fast.Band.valid (r:=14) (k:=22) (s:=1) (by decide +kernel)
theorem rows1184 : Fast.Chunk cfg 1184 1 :=
  Fast.Band.valid (r:=15) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
