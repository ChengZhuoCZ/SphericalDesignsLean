import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows735 : Fast.Chunk cfg 735 1 :=
  Fast.Band.valid (r:=10) (k:=26) (s:=1) (by decide +kernel)
theorem rows736 : Fast.Chunk cfg 736 2 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=1) (by decide +kernel)
theorem rows738 : Fast.Chunk cfg 738 2 :=
  Fast.Band.valid (r:=11) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
