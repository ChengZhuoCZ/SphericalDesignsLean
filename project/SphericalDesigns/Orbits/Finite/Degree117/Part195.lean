import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows585 : Fast.Chunk cfg 585 1 :=
  Fast.Band.valid (r:=12) (k:=20) (s:=2) (by decide +kernel)
theorem rows586 : Fast.Chunk cfg 586 1 :=
  Fast.Band.valid (r:=12) (k:=22) (s:=2) (by decide +kernel)
theorem rows587 : Fast.Chunk cfg 587 1 :=
  Fast.Band.valid (r:=12) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
