import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows440 : Fast.Chunk cfg 440 3 :=
  Fast.Band.valid (r:=11) (k:=24) (s:=2) (by decide +kernel)
theorem rows443 : Fast.Chunk cfg 443 3 :=
  Fast.Band.valid (r:=11) (k:=30) (s:=2) (by decide +kernel)
theorem rows446 : Fast.Chunk cfg 446 3 :=
  Fast.Band.valid (r:=11) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
