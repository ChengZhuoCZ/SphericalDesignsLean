import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows861 : Fast.Chunk cfg 861 1 :=
  Fast.Band.valid (r:=10) (k:=22) (s:=1) (by decide +kernel)
theorem rows862 : Fast.Chunk cfg 862 1 :=
  Fast.Band.valid (r:=10) (k:=23) (s:=1) (by decide +kernel)
theorem rows863 : Fast.Chunk cfg 863 1 :=
  Fast.Band.valid (r:=10) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
