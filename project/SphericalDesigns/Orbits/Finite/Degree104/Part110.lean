import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows653 : Fast.Chunk cfg 653 2 :=
  Fast.Band.valid (r:=8) (k:=38) (s:=1) (by decide +kernel)
theorem rows655 : Fast.Chunk cfg 655 1 :=
  Fast.Band.valid (r:=8) (k:=40) (s:=1) (by decide +kernel)
theorem rows656 : Fast.Chunk cfg 656 2 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104
