import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows495 : Fast.Chunk cfg 495 1 :=
  Fast.Band.valid (r:=7) (k:=54) (s:=2) (by decide +kernel)
theorem rows496 : Fast.Chunk cfg 496 1 :=
  Fast.Band.valid (r:=7) (k:=56) (s:=2) (by decide +kernel)
theorem rows497 : Fast.Chunk cfg 497 1 :=
  Fast.Band.valid (r:=7) (k:=58) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
