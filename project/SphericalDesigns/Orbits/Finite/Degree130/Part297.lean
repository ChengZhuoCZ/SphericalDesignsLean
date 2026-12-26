import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows891 : Fast.Chunk cfg 891 1 :=
  Fast.Band.valid (r:=11) (k:=1) (s:=1) (by decide +kernel)
theorem rows892 : Fast.Chunk cfg 892 1 :=
  Fast.Band.valid (r:=11) (k:=2) (s:=1) (by decide +kernel)
theorem rows893 : Fast.Chunk cfg 893 1 :=
  Fast.Band.valid (r:=11) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
