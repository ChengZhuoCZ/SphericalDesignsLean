import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows89 : Fast.Chunk cfg 89 5 :=
  Fast.Band.valid (r:=2) (k:=20) (s:=2) (by decide +kernel)
theorem rows94 : Fast.Chunk cfg 94 5 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=2) (by decide +kernel)
theorem rows99 : Fast.Chunk cfg 99 5 :=
  Fast.Band.valid (r:=2) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
