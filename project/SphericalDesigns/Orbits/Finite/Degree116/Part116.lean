import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows348 : Fast.Chunk cfg 348 1 :=
  Fast.Band.valid (r:=3) (k:=22) (s:=1) (by decide +kernel)
theorem rows349 : Fast.Chunk cfg 349 1 :=
  Fast.Band.valid (r:=3) (k:=23) (s:=1) (by decide +kernel)
theorem rows350 : Fast.Chunk cfg 350 1 :=
  Fast.Band.valid (r:=3) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
