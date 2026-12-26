import SphericalDesigns.Orbits.Finite.Degree109.Inputs

namespace SphericalDesigns.Orbits.Degree109
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows89 : Fast.Chunk cfg 89 5 :=
  Fast.Band.valid (r:=1) (k:=70) (s:=2) (by decide +kernel)
theorem rows94 : Fast.Chunk cfg 94 5 :=
  Fast.Band.valid (r:=1) (k:=80) (s:=2) (by decide +kernel)
theorem rows99 : Fast.Chunk cfg 99 5 :=
  Fast.Band.valid (r:=1) (k:=90) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree109
