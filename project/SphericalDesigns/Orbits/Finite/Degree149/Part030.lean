import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows180 : Fast.Chunk cfg 180 2 :=
  Fast.Band.valid (r:=2) (k:=72) (s:=2) (by decide +kernel)
theorem rows182 : Fast.Chunk cfg 182 2 :=
  Fast.Band.valid (r:=2) (k:=76) (s:=2) (by decide +kernel)
theorem rows184 : Fast.Chunk cfg 184 2 :=
  Fast.Band.valid (r:=2) (k:=80) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
