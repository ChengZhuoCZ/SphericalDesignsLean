import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1029 : Fast.Chunk cfg 1029 1 :=
  Fast.Band.valid (r:=11) (k:=29) (s:=1) (by decide +kernel)
theorem rows1030 : Fast.Chunk cfg 1030 1 :=
  Fast.Band.valid (r:=11) (k:=30) (s:=1) (by decide +kernel)
theorem rows1031 : Fast.Chunk cfg 1031 1 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
