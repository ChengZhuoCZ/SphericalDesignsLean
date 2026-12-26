import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows230 : Fast.Chunk cfg 230 5 :=
  Fast.Band.valid (r:=6) (k:=30) (s:=2) (by decide +kernel)
theorem rows235 : Fast.Chunk cfg 235 5 :=
  Fast.Band.valid (r:=6) (k:=40) (s:=2) (by decide +kernel)
theorem rows240 : Fast.Chunk cfg 240 4 :=
  Fast.Band.valid (r:=6) (k:=50) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
