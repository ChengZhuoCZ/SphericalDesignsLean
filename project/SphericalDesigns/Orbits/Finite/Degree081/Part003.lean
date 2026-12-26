import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows45 : Fast.Chunk cfg 45 5 :=
  Fast.Band.valid (r:=1) (k:=10) (s:=2) (by decide +kernel)
theorem rows50 : Fast.Chunk cfg 50 5 :=
  Fast.Band.valid (r:=1) (k:=20) (s:=2) (by decide +kernel)
theorem rows55 : Fast.Chunk cfg 55 5 :=
  Fast.Band.valid (r:=1) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
