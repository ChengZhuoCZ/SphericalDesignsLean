import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows846 : Fast.Chunk cfg 846 2 :=
  Fast.Band.valid (r:=13) (k:=2) (s:=1) (by decide +kernel)
theorem rows848 : Fast.Chunk cfg 848 2 :=
  Fast.Band.valid (r:=13) (k:=4) (s:=1) (by decide +kernel)
theorem rows850 : Fast.Chunk cfg 850 2 :=
  Fast.Band.valid (r:=13) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
