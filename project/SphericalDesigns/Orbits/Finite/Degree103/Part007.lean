import SphericalDesigns.Orbits.Finite.Degree103.Inputs

namespace SphericalDesigns.Orbits.Degree103
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows99 : Fast.Chunk cfg 99 5 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=2) (by decide +kernel)
theorem rows104 : Fast.Chunk cfg 104 5 :=
  Fast.Band.valid (r:=2) (k:=10) (s:=2) (by decide +kernel)
theorem rows109 : Fast.Chunk cfg 109 5 :=
  Fast.Band.valid (r:=2) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree103
