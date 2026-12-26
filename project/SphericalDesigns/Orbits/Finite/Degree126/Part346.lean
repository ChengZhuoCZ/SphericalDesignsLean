import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1038 : Fast.Chunk cfg 1038 1 :=
  Fast.Band.valid (r:=13) (k:=12) (s:=1) (by decide +kernel)
theorem rows1039 : Fast.Chunk cfg 1039 1 :=
  Fast.Band.valid (r:=13) (k:=13) (s:=1) (by decide +kernel)
theorem rows1040 : Fast.Chunk cfg 1040 1 :=
  Fast.Band.valid (r:=13) (k:=14) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
