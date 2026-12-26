import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows116 : Fast.Chunk cfg 116 5 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)
theorem rows121 : Fast.Chunk cfg 121 5 :=
  Fast.Band.valid (r:=3) (k:=10) (s:=2) (by decide +kernel)
theorem rows126 : Fast.Chunk cfg 126 5 :=
  Fast.Band.valid (r:=3) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
