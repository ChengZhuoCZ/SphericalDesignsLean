import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1020 : Fast.Chunk cfg 1020 1 :=
  Fast.Band.valid (r:=13) (k:=20) (s:=1) (by decide +kernel)
theorem rows1021 : Fast.Chunk cfg 1021 1 :=
  Fast.Band.valid (r:=14) (k:=0) (s:=1) (by decide +kernel)
theorem rows1022 : Fast.Chunk cfg 1022 1 :=
  Fast.Band.valid (r:=14) (k:=1) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
