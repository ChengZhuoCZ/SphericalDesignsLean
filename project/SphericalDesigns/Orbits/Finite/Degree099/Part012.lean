import SphericalDesigns.Orbits.Finite.Degree099.Inputs

namespace SphericalDesigns.Orbits.Degree099
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows238 : Fast.Chunk cfg 238 6 :=
  Fast.Band.valid (r:=6) (k:=28) (s:=2) (by decide +kernel)
theorem rows244 : Fast.Chunk cfg 244 7 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=2) (by decide +kernel)
theorem rows251 : Fast.Chunk cfg 251 7 :=
  Fast.Band.valid (r:=7) (k:=14) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree099
