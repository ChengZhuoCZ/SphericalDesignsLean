import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows354 : Fast.Chunk cfg 354 1 :=
  Fast.Band.valid (r:=2) (k:=83) (s:=1) (by decide +kernel)
theorem rows355 : Fast.Chunk cfg 355 1 :=
  Fast.Band.valid (r:=2) (k:=84) (s:=1) (by decide +kernel)
theorem rows356 : Fast.Chunk cfg 356 1 :=
  Fast.Band.valid (r:=2) (k:=85) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
