import SphericalDesigns.Orbits.Finite.Degree109.Inputs

namespace SphericalDesigns.Orbits.Degree109
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows59 : Fast.Chunk cfg 59 5 :=
  Fast.Band.valid (r:=1) (k:=10) (s:=2) (by decide +kernel)
theorem rows64 : Fast.Chunk cfg 64 5 :=
  Fast.Band.valid (r:=1) (k:=20) (s:=2) (by decide +kernel)
theorem rows69 : Fast.Chunk cfg 69 5 :=
  Fast.Band.valid (r:=1) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree109
