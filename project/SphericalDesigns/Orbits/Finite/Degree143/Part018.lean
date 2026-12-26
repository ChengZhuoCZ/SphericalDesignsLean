import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows107 : Fast.Chunk cfg 107 2 :=
  Fast.Band.valid (r:=1) (k:=72) (s:=2) (by decide +kernel)
theorem rows109 : Fast.Chunk cfg 109 2 :=
  Fast.Band.valid (r:=1) (k:=76) (s:=2) (by decide +kernel)
theorem rows111 : Fast.Chunk cfg 111 2 :=
  Fast.Band.valid (r:=1) (k:=80) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
