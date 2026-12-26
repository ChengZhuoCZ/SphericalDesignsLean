import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows449 : Fast.Chunk cfg 449 3 :=
  Fast.Band.valid (r:=11) (k:=42) (s:=2) (by decide +kernel)
theorem rows452 : Fast.Chunk cfg 452 3 :=
  Fast.Band.valid (r:=11) (k:=48) (s:=2) (by decide +kernel)
theorem rows455 : Fast.Chunk cfg 455 3 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
