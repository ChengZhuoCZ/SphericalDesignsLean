import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows861 : Fast.Chunk cfg 861 1 :=
  Fast.Band.valid (r:=23) (k:=22) (s:=2) (by decide +kernel)
theorem rows862 : Fast.Chunk cfg 862 1 :=
  Fast.Band.valid (r:=23) (k:=24) (s:=2) (by decide +kernel)
theorem rows863 : Fast.Chunk cfg 863 1 :=
  Fast.Band.valid (r:=24) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
