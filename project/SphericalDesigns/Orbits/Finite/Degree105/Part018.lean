import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows107 : Fast.Chunk cfg 107 2 :=
  Fast.Band.valid (r:=2) (k:=8) (s:=2) (by decide +kernel)
theorem rows109 : Fast.Chunk cfg 109 2 :=
  Fast.Band.valid (r:=2) (k:=12) (s:=2) (by decide +kernel)
theorem rows111 : Fast.Chunk cfg 111 2 :=
  Fast.Band.valid (r:=2) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
