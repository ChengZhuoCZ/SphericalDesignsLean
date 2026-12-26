import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows891 : Fast.Chunk cfg 891 1 :=
  Fast.Band.valid (r:=27) (k:=2) (s:=2) (by decide +kernel)
theorem rows892 : Fast.Chunk cfg 892 1 :=
  Fast.Band.valid (r:=27) (k:=4) (s:=2) (by decide +kernel)
theorem rows893 : Fast.Chunk cfg 893 1 :=
  Fast.Band.valid (r:=27) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
