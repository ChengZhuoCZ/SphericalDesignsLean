import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows975 : Fast.Chunk cfg 975 1 :=
  Fast.Band.valid (r:=11) (k:=19) (s:=1) (by decide +kernel)
theorem rows976 : Fast.Chunk cfg 976 1 :=
  Fast.Band.valid (r:=11) (k:=20) (s:=1) (by decide +kernel)
theorem rows977 : Fast.Chunk cfg 977 1 :=
  Fast.Band.valid (r:=11) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
