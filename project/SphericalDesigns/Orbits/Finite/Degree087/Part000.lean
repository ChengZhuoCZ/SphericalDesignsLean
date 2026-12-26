import SphericalDesigns.Orbits.Finite.Degree087.Inputs

namespace SphericalDesigns.Orbits.Degree087
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows0 : Fast.Chunk cfg 0 9 :=
  Fast.Band.valid (r:=0) (k:=2) (s:=2) (by decide +kernel)
theorem rows9 : Fast.Chunk cfg 9 9 :=
  Fast.Band.valid (r:=0) (k:=20) (s:=2) (by decide +kernel)
theorem rows18 : Fast.Chunk cfg 18 9 :=
  Fast.Band.valid (r:=0) (k:=38) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree087
