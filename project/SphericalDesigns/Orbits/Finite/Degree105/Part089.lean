import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows523 : Fast.Chunk cfg 523 2 :=
  Fast.Band.valid (r:=12) (k:=40) (s:=2) (by decide +kernel)
theorem rows525 : Fast.Chunk cfg 525 2 :=
  Fast.Band.valid (r:=12) (k:=44) (s:=2) (by decide +kernel)
theorem rows527 : Fast.Chunk cfg 527 2 :=
  Fast.Band.valid (r:=12) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
