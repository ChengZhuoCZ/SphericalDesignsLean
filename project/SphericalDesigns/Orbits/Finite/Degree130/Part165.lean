import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows495 : Fast.Chunk cfg 495 1 :=
  Fast.Band.valid (r:=4) (k:=32) (s:=1) (by decide +kernel)
theorem rows496 : Fast.Chunk cfg 496 1 :=
  Fast.Band.valid (r:=4) (k:=33) (s:=1) (by decide +kernel)
theorem rows497 : Fast.Chunk cfg 497 1 :=
  Fast.Band.valid (r:=4) (k:=34) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
