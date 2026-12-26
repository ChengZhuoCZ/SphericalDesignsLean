import SphericalDesigns.Orbits.Finite.Degree082.Inputs

namespace SphericalDesigns.Orbits.Degree082
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows234 : Fast.Chunk cfg 234 5 :=
  Fast.Band.valid (r:=3) (k:=10) (s:=1) (by decide +kernel)
theorem rows239 : Fast.Chunk cfg 239 5 :=
  Fast.Band.valid (r:=3) (k:=15) (s:=1) (by decide +kernel)
theorem rows244 : Fast.Chunk cfg 244 5 :=
  Fast.Band.valid (r:=3) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree082
