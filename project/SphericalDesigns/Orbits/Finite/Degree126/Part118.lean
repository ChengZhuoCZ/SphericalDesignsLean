import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows354 : Fast.Chunk cfg 354 1 :=
  Fast.Band.valid (r:=2) (k:=109) (s:=1) (by decide +kernel)
theorem rows355 : Fast.Chunk cfg 355 1 :=
  Fast.Band.valid (r:=2) (k:=110) (s:=1) (by decide +kernel)
theorem rows356 : Fast.Chunk cfg 356 1 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
