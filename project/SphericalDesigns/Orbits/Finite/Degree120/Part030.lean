import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows180 : Fast.Chunk cfg 180 2 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=1) (by decide +kernel)
theorem rows182 : Fast.Chunk cfg 182 2 :=
  Fast.Band.valid (r:=1) (k:=62) (s:=1) (by decide +kernel)
theorem rows184 : Fast.Chunk cfg 184 2 :=
  Fast.Band.valid (r:=1) (k:=64) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
