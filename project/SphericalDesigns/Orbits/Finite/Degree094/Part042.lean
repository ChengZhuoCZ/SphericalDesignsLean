import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows373 : Fast.Chunk cfg 373 3 :=
  Fast.Band.valid (r:=4) (k:=42) (s:=1) (by decide +kernel)
theorem rows376 : Fast.Chunk cfg 376 3 :=
  Fast.Band.valid (r:=4) (k:=45) (s:=1) (by decide +kernel)
theorem rows379 : Fast.Chunk cfg 379 3 :=
  Fast.Band.valid (r:=4) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
