import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows729 : Fast.Chunk cfg 729 1 :=
  Fast.Band.valid (r:=7) (k:=37) (s:=1) (by decide +kernel)
theorem rows730 : Fast.Chunk cfg 730 1 :=
  Fast.Band.valid (r:=7) (k:=38) (s:=1) (by decide +kernel)
theorem rows731 : Fast.Chunk cfg 731 1 :=
  Fast.Band.valid (r:=7) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
