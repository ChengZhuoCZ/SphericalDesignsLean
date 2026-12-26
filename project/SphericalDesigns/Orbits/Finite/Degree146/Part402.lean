import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1206 : Fast.Chunk cfg 1206 1 :=
  Fast.Band.valid (r:=11) (k:=30) (s:=1) (by decide +kernel)
theorem rows1207 : Fast.Chunk cfg 1207 1 :=
  Fast.Band.valid (r:=11) (k:=31) (s:=1) (by decide +kernel)
theorem rows1208 : Fast.Chunk cfg 1208 1 :=
  Fast.Band.valid (r:=11) (k:=32) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
