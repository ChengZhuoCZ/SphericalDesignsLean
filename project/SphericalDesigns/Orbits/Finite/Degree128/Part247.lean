import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows741 : Fast.Chunk cfg 741 1 :=
  Fast.Band.valid (r:=7) (k:=49) (s:=1) (by decide +kernel)
theorem rows742 : Fast.Chunk cfg 742 1 :=
  Fast.Band.valid (r:=7) (k:=50) (s:=1) (by decide +kernel)
theorem rows743 : Fast.Chunk cfg 743 1 :=
  Fast.Band.valid (r:=7) (k:=51) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
