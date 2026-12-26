import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows735 : Fast.Chunk cfg 735 1 :=
  Fast.Band.valid (r:=7) (k:=43) (s:=1) (by decide +kernel)
theorem rows736 : Fast.Chunk cfg 736 1 :=
  Fast.Band.valid (r:=7) (k:=44) (s:=1) (by decide +kernel)
theorem rows737 : Fast.Chunk cfg 737 1 :=
  Fast.Band.valid (r:=7) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
