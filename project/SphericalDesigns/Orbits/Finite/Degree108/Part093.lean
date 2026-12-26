import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows552 : Fast.Chunk cfg 552 2 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=1) (by decide +kernel)
theorem rows554 : Fast.Chunk cfg 554 2 :=
  Fast.Band.valid (r:=7) (k:=2) (s:=1) (by decide +kernel)
theorem rows556 : Fast.Chunk cfg 556 2 :=
  Fast.Band.valid (r:=7) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108
