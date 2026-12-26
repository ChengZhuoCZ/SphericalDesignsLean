import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows492 : Fast.Chunk cfg 492 3 :=
  Fast.Band.valid (r:=13) (k:=24) (s:=2) (by decide +kernel)
theorem rows495 : Fast.Chunk cfg 495 3 :=
  Fast.Band.valid (r:=13) (k:=30) (s:=2) (by decide +kernel)
theorem rows498 : Fast.Chunk cfg 498 3 :=
  Fast.Band.valid (r:=13) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
