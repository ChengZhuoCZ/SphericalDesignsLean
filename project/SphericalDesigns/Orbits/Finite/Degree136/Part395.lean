import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1185 : Fast.Chunk cfg 1185 1 :=
  Fast.Band.valid (r:=13) (k:=29) (s:=1) (by decide +kernel)
theorem rows1186 : Fast.Chunk cfg 1186 1 :=
  Fast.Band.valid (r:=13) (k:=30) (s:=1) (by decide +kernel)
theorem rows1187 : Fast.Chunk cfg 1187 1 :=
  Fast.Band.valid (r:=13) (k:=31) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
