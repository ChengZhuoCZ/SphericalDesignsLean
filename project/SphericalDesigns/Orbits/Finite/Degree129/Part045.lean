import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows397 : Fast.Chunk cfg 397 3 :=
  Fast.Band.valid (r:=8) (k:=36) (s:=2) (by decide +kernel)
theorem rows400 : Fast.Chunk cfg 400 3 :=
  Fast.Band.valid (r:=8) (k:=42) (s:=2) (by decide +kernel)
theorem rows403 : Fast.Chunk cfg 403 1 :=
  Fast.Band.valid (r:=8) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129
