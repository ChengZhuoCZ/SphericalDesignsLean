import SphericalDesigns.Orbits.Finite.Degree109.Inputs

namespace SphericalDesigns.Orbits.Degree109
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows119 : Fast.Chunk cfg 119 5 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=2) (by decide +kernel)
theorem rows124 : Fast.Chunk cfg 124 5 :=
  Fast.Band.valid (r:=2) (k:=40) (s:=2) (by decide +kernel)
theorem rows129 : Fast.Chunk cfg 129 5 :=
  Fast.Band.valid (r:=2) (k:=50) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree109
