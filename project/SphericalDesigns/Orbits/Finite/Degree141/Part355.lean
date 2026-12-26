import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1065 : Fast.Chunk cfg 1065 1 :=
  Fast.Band.valid (r:=20) (k:=52) (s:=2) (by decide +kernel)
theorem rows1066 : Fast.Chunk cfg 1066 1 :=
  Fast.Band.valid (r:=20) (k:=54) (s:=2) (by decide +kernel)
theorem rows1067 : Fast.Chunk cfg 1067 1 :=
  Fast.Band.valid (r:=20) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
