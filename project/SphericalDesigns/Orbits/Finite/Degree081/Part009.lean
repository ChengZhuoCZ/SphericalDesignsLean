import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows131 : Fast.Chunk cfg 131 5 :=
  Fast.Band.valid (r:=3) (k:=30) (s:=2) (by decide +kernel)
theorem rows136 : Fast.Chunk cfg 136 5 :=
  Fast.Band.valid (r:=3) (k:=40) (s:=2) (by decide +kernel)
theorem rows141 : Fast.Chunk cfg 141 5 :=
  Fast.Band.valid (r:=3) (k:=50) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
