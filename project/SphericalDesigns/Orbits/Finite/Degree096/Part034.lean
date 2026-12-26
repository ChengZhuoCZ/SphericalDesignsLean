import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows305 : Fast.Chunk cfg 305 3 :=
  Fast.Band.valid (r:=3) (k:=39) (s:=1) (by decide +kernel)
theorem rows308 : Fast.Chunk cfg 308 3 :=
  Fast.Band.valid (r:=3) (k:=42) (s:=1) (by decide +kernel)
theorem rows311 : Fast.Chunk cfg 311 3 :=
  Fast.Band.valid (r:=3) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
