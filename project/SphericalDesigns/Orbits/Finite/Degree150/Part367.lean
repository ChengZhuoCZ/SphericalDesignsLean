import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1101 : Fast.Chunk cfg 1101 1 :=
  Fast.Band.valid (r:=10) (k:=42) (s:=1) (by decide +kernel)
theorem rows1102 : Fast.Chunk cfg 1102 1 :=
  Fast.Band.valid (r:=10) (k:=43) (s:=1) (by decide +kernel)
theorem rows1103 : Fast.Chunk cfg 1103 1 :=
  Fast.Band.valid (r:=10) (k:=44) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
