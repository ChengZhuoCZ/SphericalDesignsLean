import SphericalDesigns.Orbits.Finite.Degree091.Inputs

namespace SphericalDesigns.Orbits.Degree091
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows236 : Fast.Chunk cfg 236 1 :=
  Fast.Band.valid (r:=6) (k:=42) (s:=2) (by decide +kernel)
theorem rows237 : Fast.Chunk cfg 237 7 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=2) (by decide +kernel)
theorem rows244 : Fast.Chunk cfg 244 7 :=
  Fast.Band.valid (r:=7) (k:=14) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree091
