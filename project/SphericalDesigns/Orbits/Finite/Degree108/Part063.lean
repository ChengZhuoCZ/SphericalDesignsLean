import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows375 : Fast.Chunk cfg 375 2 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=1) (by decide +kernel)
theorem rows377 : Fast.Chunk cfg 377 2 :=
  Fast.Band.valid (r:=4) (k:=2) (s:=1) (by decide +kernel)
theorem rows379 : Fast.Chunk cfg 379 2 :=
  Fast.Band.valid (r:=4) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108
