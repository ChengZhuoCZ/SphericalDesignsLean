import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows996 : Fast.Chunk cfg 996 1 :=
  Fast.Band.valid (r:=12) (k:=1) (s:=1) (by decide +kernel)
theorem rows997 : Fast.Chunk cfg 997 1 :=
  Fast.Band.valid (r:=12) (k:=2) (s:=1) (by decide +kernel)
theorem rows998 : Fast.Chunk cfg 998 1 :=
  Fast.Band.valid (r:=12) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
