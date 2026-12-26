import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1020 : Fast.Chunk cfg 1020 1 :=
  Fast.Band.valid (r:=10) (k:=31) (s:=1) (by decide +kernel)
theorem rows1021 : Fast.Chunk cfg 1021 1 :=
  Fast.Band.valid (r:=10) (k:=32) (s:=1) (by decide +kernel)
theorem rows1022 : Fast.Chunk cfg 1022 1 :=
  Fast.Band.valid (r:=10) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
