import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows500 : Fast.Chunk cfg 500 3 :=
  Fast.Band.valid (r:=6) (k:=39) (s:=1) (by decide +kernel)
theorem rows503 : Fast.Chunk cfg 503 3 :=
  Fast.Band.valid (r:=6) (k:=42) (s:=1) (by decide +kernel)
theorem rows506 : Fast.Chunk cfg 506 3 :=
  Fast.Band.valid (r:=6) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
