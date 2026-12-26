import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1038 : Fast.Chunk cfg 1038 1 :=
  Fast.Band.valid (r:=10) (k:=29) (s:=1) (by decide +kernel)
theorem rows1039 : Fast.Chunk cfg 1039 1 :=
  Fast.Band.valid (r:=10) (k:=30) (s:=1) (by decide +kernel)
theorem rows1040 : Fast.Chunk cfg 1040 1 :=
  Fast.Band.valid (r:=10) (k:=31) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
