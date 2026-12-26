import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows765 : Fast.Chunk cfg 765 1 :=
  Fast.Band.valid (r:=18) (k:=20) (s:=2) (by decide +kernel)
theorem rows766 : Fast.Chunk cfg 766 1 :=
  Fast.Band.valid (r:=18) (k:=22) (s:=2) (by decide +kernel)
theorem rows767 : Fast.Chunk cfg 767 1 :=
  Fast.Band.valid (r:=18) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
