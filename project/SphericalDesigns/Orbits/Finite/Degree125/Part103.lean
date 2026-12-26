import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows612 : Fast.Chunk cfg 612 2 :=
  Fast.Band.valid (r:=14) (k:=8) (s:=2) (by decide +kernel)
theorem rows614 : Fast.Chunk cfg 614 2 :=
  Fast.Band.valid (r:=14) (k:=12) (s:=2) (by decide +kernel)
theorem rows616 : Fast.Chunk cfg 616 2 :=
  Fast.Band.valid (r:=14) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
