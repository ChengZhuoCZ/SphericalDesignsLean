import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows183 : Fast.Chunk cfg 183 1 :=
  Fast.Band.valid (r:=2) (k:=80) (s:=2) (by decide +kernel)
theorem rows184 : Fast.Chunk cfg 184 1 :=
  Fast.Band.valid (r:=2) (k:=82) (s:=2) (by decide +kernel)
theorem rows185 : Fast.Chunk cfg 185 1 :=
  Fast.Band.valid (r:=2) (k:=84) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
