import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows352 : Fast.Chunk cfg 352 2 :=
  Fast.Band.valid (r:=5) (k:=56) (s:=2) (by decide +kernel)
theorem rows354 : Fast.Chunk cfg 354 2 :=
  Fast.Band.valid (r:=5) (k:=60) (s:=2) (by decide +kernel)
theorem rows356 : Fast.Chunk cfg 356 2 :=
  Fast.Band.valid (r:=5) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
