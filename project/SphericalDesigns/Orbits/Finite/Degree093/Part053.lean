import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows463 : Fast.Chunk cfg 463 3 :=
  Fast.Band.valid (r:=13) (k:=18) (s:=2) (by decide +kernel)
theorem rows466 : Fast.Chunk cfg 466 3 :=
  Fast.Band.valid (r:=13) (k:=24) (s:=2) (by decide +kernel)
theorem rows469 : Fast.Chunk cfg 469 3 :=
  Fast.Band.valid (r:=13) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
