import SphericalDesigns.Orbits.Finite.Degree099.Inputs

namespace SphericalDesigns.Orbits.Degree099
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows141 : Fast.Chunk cfg 141 7 :=
  Fast.Band.valid (r:=3) (k:=14) (s:=2) (by decide +kernel)
theorem rows148 : Fast.Chunk cfg 148 7 :=
  Fast.Band.valid (r:=3) (k:=28) (s:=2) (by decide +kernel)
theorem rows155 : Fast.Chunk cfg 155 7 :=
  Fast.Band.valid (r:=3) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree099
