import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1185 : Fast.Chunk cfg 1185 1 :=
  Fast.Band.valid (r:=11) (k:=9) (s:=1) (by decide +kernel)
theorem rows1186 : Fast.Chunk cfg 1186 1 :=
  Fast.Band.valid (r:=11) (k:=10) (s:=1) (by decide +kernel)
theorem rows1187 : Fast.Chunk cfg 1187 1 :=
  Fast.Band.valid (r:=11) (k:=11) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
