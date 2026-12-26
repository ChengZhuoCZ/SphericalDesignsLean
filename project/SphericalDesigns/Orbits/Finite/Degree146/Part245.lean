import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows735 : Fast.Chunk cfg 735 1 :=
  Fast.Band.valid (r:=5) (k:=81) (s:=1) (by decide +kernel)
theorem rows736 : Fast.Chunk cfg 736 1 :=
  Fast.Band.valid (r:=5) (k:=82) (s:=1) (by decide +kernel)
theorem rows737 : Fast.Chunk cfg 737 1 :=
  Fast.Band.valid (r:=5) (k:=83) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
