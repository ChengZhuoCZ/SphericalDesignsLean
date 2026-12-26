import SphericalDesigns.Orbits.Finite.Degree078.Inputs

namespace SphericalDesigns.Orbits.Degree078
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows301 : Fast.Chunk cfg 301 7 :=
  Fast.Band.valid (r:=5) (k:=7) (s:=1) (by decide +kernel)
theorem rows308 : Fast.Chunk cfg 308 7 :=
  Fast.Band.valid (r:=5) (k:=14) (s:=1) (by decide +kernel)
theorem rows315 : Fast.Chunk cfg 315 7 :=
  Fast.Band.valid (r:=5) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree078
