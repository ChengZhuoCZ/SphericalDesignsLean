import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows184 : Fast.Chunk cfg 184 3 :=
  Fast.Band.valid (r:=4) (k:=18) (s:=2) (by decide +kernel)
theorem rows187 : Fast.Chunk cfg 187 3 :=
  Fast.Band.valid (r:=4) (k:=24) (s:=2) (by decide +kernel)
theorem rows190 : Fast.Chunk cfg 190 3 :=
  Fast.Band.valid (r:=4) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
