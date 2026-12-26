import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows446 : Fast.Chunk cfg 446 3 :=
  Fast.Band.valid (r:=5) (k:=42) (s:=1) (by decide +kernel)
theorem rows449 : Fast.Chunk cfg 449 3 :=
  Fast.Band.valid (r:=5) (k:=45) (s:=1) (by decide +kernel)
theorem rows452 : Fast.Chunk cfg 452 3 :=
  Fast.Band.valid (r:=5) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
