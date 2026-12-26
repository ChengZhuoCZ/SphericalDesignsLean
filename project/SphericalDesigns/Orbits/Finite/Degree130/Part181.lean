import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows543 : Fast.Chunk cfg 543 1 :=
  Fast.Band.valid (r:=4) (k:=80) (s:=1) (by decide +kernel)
theorem rows544 : Fast.Chunk cfg 544 1 :=
  Fast.Band.valid (r:=4) (k:=81) (s:=1) (by decide +kernel)
theorem rows545 : Fast.Chunk cfg 545 1 :=
  Fast.Band.valid (r:=4) (k:=82) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
