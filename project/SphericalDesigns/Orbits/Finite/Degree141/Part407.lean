import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1221 : Fast.Chunk cfg 1221 1 :=
  Fast.Band.valid (r:=27) (k:=14) (s:=2) (by decide +kernel)
theorem rows1222 : Fast.Chunk cfg 1222 1 :=
  Fast.Band.valid (r:=27) (k:=16) (s:=2) (by decide +kernel)
theorem rows1223 : Fast.Chunk cfg 1223 1 :=
  Fast.Band.valid (r:=27) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
