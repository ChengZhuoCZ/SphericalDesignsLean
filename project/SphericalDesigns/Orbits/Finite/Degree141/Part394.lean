import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1182 : Fast.Chunk cfg 1182 1 :=
  Fast.Band.valid (r:=25) (k:=16) (s:=2) (by decide +kernel)
theorem rows1183 : Fast.Chunk cfg 1183 1 :=
  Fast.Band.valid (r:=25) (k:=18) (s:=2) (by decide +kernel)
theorem rows1184 : Fast.Chunk cfg 1184 1 :=
  Fast.Band.valid (r:=25) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
