import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1035 : Fast.Chunk cfg 1035 1 :=
  Fast.Band.valid (r:=12) (k:=4) (s:=1) (by decide +kernel)
theorem rows1036 : Fast.Chunk cfg 1036 1 :=
  Fast.Band.valid (r:=12) (k:=5) (s:=1) (by decide +kernel)
theorem rows1037 : Fast.Chunk cfg 1037 1 :=
  Fast.Band.valid (r:=12) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
