import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows666 : Fast.Chunk cfg 666 2 :=
  Fast.Band.valid (r:=19) (k:=4) (s:=2) (by decide +kernel)
theorem rows668 : Fast.Chunk cfg 668 2 :=
  Fast.Band.valid (r:=19) (k:=8) (s:=2) (by decide +kernel)
theorem rows670 : Fast.Chunk cfg 670 2 :=
  Fast.Band.valid (r:=19) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
