import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows108 : Fast.Chunk cfg 108 2 :=
  Fast.Band.valid (r:=1) (k:=92) (s:=2) (by decide +kernel)
theorem rows110 : Fast.Chunk cfg 110 2 :=
  Fast.Band.valid (r:=1) (k:=96) (s:=2) (by decide +kernel)
theorem rows112 : Fast.Chunk cfg 112 2 :=
  Fast.Band.valid (r:=1) (k:=100) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
