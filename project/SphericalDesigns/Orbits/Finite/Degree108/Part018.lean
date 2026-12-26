import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows108 : Fast.Chunk cfg 108 2 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=1) (by decide +kernel)
theorem rows110 : Fast.Chunk cfg 110 2 :=
  Fast.Band.valid (r:=1) (k:=2) (s:=1) (by decide +kernel)
theorem rows112 : Fast.Chunk cfg 112 2 :=
  Fast.Band.valid (r:=1) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108
