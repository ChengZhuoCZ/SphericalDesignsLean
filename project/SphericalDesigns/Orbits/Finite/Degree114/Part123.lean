import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows731 : Fast.Chunk cfg 731 2 :=
  Fast.Band.valid (r:=8) (k:=36) (s:=1) (by decide +kernel)
theorem rows733 : Fast.Chunk cfg 733 2 :=
  Fast.Band.valid (r:=8) (k:=38) (s:=1) (by decide +kernel)
theorem rows735 : Fast.Chunk cfg 735 2 :=
  Fast.Band.valid (r:=8) (k:=40) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
