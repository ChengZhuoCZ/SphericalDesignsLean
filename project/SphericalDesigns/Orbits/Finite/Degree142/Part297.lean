import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows891 : Fast.Chunk cfg 891 1 :=
  Fast.Band.valid (r:=7) (k:=59) (s:=1) (by decide +kernel)
theorem rows892 : Fast.Chunk cfg 892 1 :=
  Fast.Band.valid (r:=7) (k:=60) (s:=1) (by decide +kernel)
theorem rows893 : Fast.Chunk cfg 893 1 :=
  Fast.Band.valid (r:=7) (k:=61) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
