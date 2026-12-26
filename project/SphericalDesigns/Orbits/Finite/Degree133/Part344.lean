import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1032 : Fast.Chunk cfg 1032 1 :=
  Fast.Band.valid (r:=22) (k:=42) (s:=2) (by decide +kernel)
theorem rows1033 : Fast.Chunk cfg 1033 1 :=
  Fast.Band.valid (r:=22) (k:=44) (s:=2) (by decide +kernel)
theorem rows1034 : Fast.Chunk cfg 1034 1 :=
  Fast.Band.valid (r:=23) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
