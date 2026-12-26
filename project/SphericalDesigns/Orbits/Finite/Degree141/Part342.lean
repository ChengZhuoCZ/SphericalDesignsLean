import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1026 : Fast.Chunk cfg 1026 1 :=
  Fast.Band.valid (r:=19) (k:=40) (s:=2) (by decide +kernel)
theorem rows1027 : Fast.Chunk cfg 1027 1 :=
  Fast.Band.valid (r:=19) (k:=42) (s:=2) (by decide +kernel)
theorem rows1028 : Fast.Chunk cfg 1028 1 :=
  Fast.Band.valid (r:=19) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
