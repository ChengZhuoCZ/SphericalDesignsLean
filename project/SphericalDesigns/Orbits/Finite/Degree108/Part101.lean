import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows599 : Fast.Chunk cfg 599 2 :=
  Fast.Band.valid (r:=8) (k:=8) (s:=1) (by decide +kernel)
theorem rows601 : Fast.Chunk cfg 601 2 :=
  Fast.Band.valid (r:=8) (k:=10) (s:=1) (by decide +kernel)
theorem rows603 : Fast.Chunk cfg 603 2 :=
  Fast.Band.valid (r:=8) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108
