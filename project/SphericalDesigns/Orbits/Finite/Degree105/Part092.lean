import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows540 : Fast.Chunk cfg 540 2 :=
  Fast.Band.valid (r:=13) (k:=16) (s:=2) (by decide +kernel)
theorem rows542 : Fast.Chunk cfg 542 2 :=
  Fast.Band.valid (r:=13) (k:=20) (s:=2) (by decide +kernel)
theorem rows544 : Fast.Chunk cfg 544 2 :=
  Fast.Band.valid (r:=13) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
