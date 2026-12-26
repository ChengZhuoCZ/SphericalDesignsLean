import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows142 : Fast.Chunk cfg 142 3 :=
  Fast.Band.valid (r:=2) (k:=36) (s:=2) (by decide +kernel)
theorem rows145 : Fast.Chunk cfg 145 3 :=
  Fast.Band.valid (r:=2) (k:=42) (s:=2) (by decide +kernel)
theorem rows148 : Fast.Chunk cfg 148 3 :=
  Fast.Band.valid (r:=2) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129
