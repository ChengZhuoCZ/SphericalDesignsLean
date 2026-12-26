import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows336 : Fast.Chunk cfg 336 2 :=
  Fast.Band.valid (r:=7) (k:=16) (s:=2) (by decide +kernel)
theorem rows338 : Fast.Chunk cfg 338 2 :=
  Fast.Band.valid (r:=7) (k:=20) (s:=2) (by decide +kernel)
theorem rows340 : Fast.Chunk cfg 340 2 :=
  Fast.Band.valid (r:=7) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
