import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows183 : Fast.Chunk cfg 183 1 :=
  Fast.Band.valid (r:=1) (k:=57) (s:=1) (by decide +kernel)
theorem rows184 : Fast.Chunk cfg 184 1 :=
  Fast.Band.valid (r:=1) (k:=58) (s:=1) (by decide +kernel)
theorem rows185 : Fast.Chunk cfg 185 1 :=
  Fast.Band.valid (r:=1) (k:=59) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
