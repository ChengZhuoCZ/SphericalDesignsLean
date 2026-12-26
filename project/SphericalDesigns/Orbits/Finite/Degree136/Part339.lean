import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1017 : Fast.Chunk cfg 1017 1 :=
  Fast.Band.valid (r:=10) (k:=8) (s:=1) (by decide +kernel)
theorem rows1018 : Fast.Chunk cfg 1018 1 :=
  Fast.Band.valid (r:=10) (k:=9) (s:=1) (by decide +kernel)
theorem rows1019 : Fast.Chunk cfg 1019 1 :=
  Fast.Band.valid (r:=10) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
