import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows443 : Fast.Chunk cfg 443 3 :=
  Fast.Band.valid (r:=5) (k:=39) (s:=1) (by decide +kernel)
theorem rows446 : Fast.Chunk cfg 446 3 :=
  Fast.Band.valid (r:=5) (k:=42) (s:=1) (by decide +kernel)
theorem rows449 : Fast.Chunk cfg 449 3 :=
  Fast.Band.valid (r:=5) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100
