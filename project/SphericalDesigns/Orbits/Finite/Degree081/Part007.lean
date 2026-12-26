import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows104 : Fast.Chunk cfg 104 5 :=
  Fast.Band.valid (r:=2) (k:=50) (s:=2) (by decide +kernel)
theorem rows109 : Fast.Chunk cfg 109 5 :=
  Fast.Band.valid (r:=2) (k:=60) (s:=2) (by decide +kernel)
theorem rows114 : Fast.Chunk cfg 114 2 :=
  Fast.Band.valid (r:=2) (k:=70) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
