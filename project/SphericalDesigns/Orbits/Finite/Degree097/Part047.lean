import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows414 : Fast.Chunk cfg 414 3 :=
  Fast.Band.valid (r:=10) (k:=30) (s:=2) (by decide +kernel)
theorem rows417 : Fast.Chunk cfg 417 3 :=
  Fast.Band.valid (r:=10) (k:=36) (s:=2) (by decide +kernel)
theorem rows420 : Fast.Chunk cfg 420 3 :=
  Fast.Band.valid (r:=10) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
