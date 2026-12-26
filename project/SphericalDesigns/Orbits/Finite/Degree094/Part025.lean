import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows223 : Fast.Chunk cfg 223 3 :=
  Fast.Band.valid (r:=2) (k:=42) (s:=1) (by decide +kernel)
theorem rows226 : Fast.Chunk cfg 226 3 :=
  Fast.Band.valid (r:=2) (k:=45) (s:=1) (by decide +kernel)
theorem rows229 : Fast.Chunk cfg 229 3 :=
  Fast.Band.valid (r:=2) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
