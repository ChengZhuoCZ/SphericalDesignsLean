import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows354 : Fast.Chunk cfg 354 1 :=
  Fast.Band.valid (r:=2) (k:=93) (s:=1) (by decide +kernel)
theorem rows355 : Fast.Chunk cfg 355 1 :=
  Fast.Band.valid (r:=2) (k:=94) (s:=1) (by decide +kernel)
theorem rows356 : Fast.Chunk cfg 356 1 :=
  Fast.Band.valid (r:=2) (k:=95) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
