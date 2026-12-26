import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1206 : Fast.Chunk cfg 1206 1 :=
  Fast.Band.valid (r:=14) (k:=17) (s:=1) (by decide +kernel)
theorem rows1207 : Fast.Chunk cfg 1207 1 :=
  Fast.Band.valid (r:=14) (k:=18) (s:=1) (by decide +kernel)
theorem rows1208 : Fast.Chunk cfg 1208 1 :=
  Fast.Band.valid (r:=14) (k:=19) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
