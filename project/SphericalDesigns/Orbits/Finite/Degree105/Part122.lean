import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows711 : Fast.Chunk cfg 711 1 :=
  Fast.Band.valid (r:=22) (k:=16) (s:=2) (by decide +kernel)
theorem rows712 : Fast.Chunk cfg 712 2 :=
  Fast.Band.valid (r:=23) (k:=0) (s:=2) (by decide +kernel)
theorem rows714 : Fast.Chunk cfg 714 2 :=
  Fast.Band.valid (r:=23) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
