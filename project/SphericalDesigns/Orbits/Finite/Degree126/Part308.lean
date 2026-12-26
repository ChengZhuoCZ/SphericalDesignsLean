import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows924 : Fast.Chunk cfg 924 1 :=
  Fast.Band.valid (r:=10) (k:=15) (s:=1) (by decide +kernel)
theorem rows925 : Fast.Chunk cfg 925 1 :=
  Fast.Band.valid (r:=10) (k:=16) (s:=1) (by decide +kernel)
theorem rows926 : Fast.Chunk cfg 926 1 :=
  Fast.Band.valid (r:=10) (k:=17) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
