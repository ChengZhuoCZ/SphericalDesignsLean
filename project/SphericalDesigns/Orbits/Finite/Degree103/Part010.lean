import SphericalDesigns.Orbits.Finite.Degree103.Inputs

namespace SphericalDesigns.Orbits.Degree103
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows143 : Fast.Chunk cfg 143 5 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)
theorem rows148 : Fast.Chunk cfg 148 5 :=
  Fast.Band.valid (r:=3) (k:=10) (s:=2) (by decide +kernel)
theorem rows153 : Fast.Chunk cfg 153 5 :=
  Fast.Band.valid (r:=3) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree103
