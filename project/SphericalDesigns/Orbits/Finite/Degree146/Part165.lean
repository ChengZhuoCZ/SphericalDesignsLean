import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows495 : Fast.Chunk cfg 495 1 :=
  Fast.Band.valid (r:=3) (k:=79) (s:=1) (by decide +kernel)
theorem rows496 : Fast.Chunk cfg 496 1 :=
  Fast.Band.valid (r:=3) (k:=80) (s:=1) (by decide +kernel)
theorem rows497 : Fast.Chunk cfg 497 1 :=
  Fast.Band.valid (r:=3) (k:=81) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
