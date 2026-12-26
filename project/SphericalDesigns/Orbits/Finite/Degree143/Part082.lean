import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows491 : Fast.Chunk cfg 491 2 :=
  Fast.Band.valid (r:=8) (k:=56) (s:=2) (by decide +kernel)
theorem rows493 : Fast.Chunk cfg 493 2 :=
  Fast.Band.valid (r:=8) (k:=60) (s:=2) (by decide +kernel)
theorem rows495 : Fast.Chunk cfg 495 2 :=
  Fast.Band.valid (r:=8) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
