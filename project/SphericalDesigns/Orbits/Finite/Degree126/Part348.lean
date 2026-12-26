import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1044 : Fast.Chunk cfg 1044 1 :=
  Fast.Band.valid (r:=13) (k:=18) (s:=1) (by decide +kernel)
theorem rows1045 : Fast.Chunk cfg 1045 1 :=
  Fast.Band.valid (r:=13) (k:=19) (s:=1) (by decide +kernel)
theorem rows1046 : Fast.Chunk cfg 1046 1 :=
  Fast.Band.valid (r:=13) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
