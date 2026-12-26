import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1080 : Fast.Chunk cfg 1080 1 :=
  Fast.Band.valid (r:=21) (k:=20) (s:=2) (by decide +kernel)
theorem rows1081 : Fast.Chunk cfg 1081 1 :=
  Fast.Band.valid (r:=21) (k:=22) (s:=2) (by decide +kernel)
theorem rows1082 : Fast.Chunk cfg 1082 1 :=
  Fast.Band.valid (r:=21) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
