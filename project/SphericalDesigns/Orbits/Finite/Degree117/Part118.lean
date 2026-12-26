import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows354 : Fast.Chunk cfg 354 1 :=
  Fast.Band.valid (r:=6) (k:=62) (s:=2) (by decide +kernel)
theorem rows355 : Fast.Chunk cfg 355 1 :=
  Fast.Band.valid (r:=6) (k:=64) (s:=2) (by decide +kernel)
theorem rows356 : Fast.Chunk cfg 356 1 :=
  Fast.Band.valid (r:=6) (k:=66) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
