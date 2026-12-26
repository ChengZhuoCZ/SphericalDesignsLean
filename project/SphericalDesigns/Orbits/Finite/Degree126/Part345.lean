import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1035 : Fast.Chunk cfg 1035 1 :=
  Fast.Band.valid (r:=13) (k:=9) (s:=1) (by decide +kernel)
theorem rows1036 : Fast.Chunk cfg 1036 1 :=
  Fast.Band.valid (r:=13) (k:=10) (s:=1) (by decide +kernel)
theorem rows1037 : Fast.Chunk cfg 1037 1 :=
  Fast.Band.valid (r:=13) (k:=11) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
