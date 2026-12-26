import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows495 : Fast.Chunk cfg 495 1 :=
  Fast.Band.valid (r:=4) (k:=44) (s:=1) (by decide +kernel)
theorem rows496 : Fast.Chunk cfg 496 1 :=
  Fast.Band.valid (r:=4) (k:=45) (s:=1) (by decide +kernel)
theorem rows497 : Fast.Chunk cfg 497 1 :=
  Fast.Band.valid (r:=4) (k:=46) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
