import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1176 : Fast.Chunk cfg 1176 1 :=
  Fast.Band.valid (r:=25) (k:=4) (s:=2) (by decide +kernel)
theorem rows1177 : Fast.Chunk cfg 1177 1 :=
  Fast.Band.valid (r:=25) (k:=6) (s:=2) (by decide +kernel)
theorem rows1178 : Fast.Chunk cfg 1178 1 :=
  Fast.Band.valid (r:=25) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
