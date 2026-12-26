import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows204 : Fast.Chunk cfg 204 5 :=
  Fast.Band.valid (r:=5) (k:=40) (s:=2) (by decide +kernel)
theorem rows209 : Fast.Chunk cfg 209 5 :=
  Fast.Band.valid (r:=5) (k:=50) (s:=2) (by decide +kernel)
theorem rows214 : Fast.Chunk cfg 214 1 :=
  Fast.Band.valid (r:=5) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
