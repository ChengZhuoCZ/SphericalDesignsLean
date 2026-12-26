import SphericalDesigns.Orbits.Finite.Degree089.Inputs

namespace SphericalDesigns.Orbits.Degree089
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows114 : Fast.Chunk cfg 114 5 :=
  Fast.Band.valid (r:=2) (k:=60) (s:=2) (by decide +kernel)
theorem rows119 : Fast.Chunk cfg 119 10 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)
theorem rows129 : Fast.Chunk cfg 129 10 :=
  Fast.Band.valid (r:=3) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree089
