import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1119 : Fast.Chunk cfg 1119 1 :=
  Fast.Band.valid (r:=22) (k:=40) (s:=2) (by decide +kernel)
theorem rows1120 : Fast.Chunk cfg 1120 1 :=
  Fast.Band.valid (r:=22) (k:=42) (s:=2) (by decide +kernel)
theorem rows1121 : Fast.Chunk cfg 1121 1 :=
  Fast.Band.valid (r:=22) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
