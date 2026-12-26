import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1128 : Fast.Chunk cfg 1128 1 :=
  Fast.Band.valid (r:=10) (k:=19) (s:=1) (by decide +kernel)
theorem rows1129 : Fast.Chunk cfg 1129 1 :=
  Fast.Band.valid (r:=10) (k:=20) (s:=1) (by decide +kernel)
theorem rows1130 : Fast.Chunk cfg 1130 1 :=
  Fast.Band.valid (r:=10) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
