import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows693 : Fast.Chunk cfg 693 2 :=
  Fast.Band.valid (r:=10) (k:=4) (s:=1) (by decide +kernel)
theorem rows695 : Fast.Chunk cfg 695 2 :=
  Fast.Band.valid (r:=10) (k:=6) (s:=1) (by decide +kernel)
theorem rows697 : Fast.Chunk cfg 697 2 :=
  Fast.Band.valid (r:=10) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104
