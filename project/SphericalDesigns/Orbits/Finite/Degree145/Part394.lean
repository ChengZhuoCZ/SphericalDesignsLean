import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1182 : Fast.Chunk cfg 1182 1 :=
  Fast.Band.valid (r:=23) (k:=20) (s:=2) (by decide +kernel)
theorem rows1183 : Fast.Chunk cfg 1183 1 :=
  Fast.Band.valid (r:=23) (k:=22) (s:=2) (by decide +kernel)
theorem rows1184 : Fast.Chunk cfg 1184 1 :=
  Fast.Band.valid (r:=23) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
