import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows133 : Fast.Chunk cfg 133 3 :=
  Fast.Band.valid (r:=1) (k:=39) (s:=1) (by decide +kernel)
theorem rows136 : Fast.Chunk cfg 136 3 :=
  Fast.Band.valid (r:=1) (k:=42) (s:=1) (by decide +kernel)
theorem rows139 : Fast.Chunk cfg 139 3 :=
  Fast.Band.valid (r:=1) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
