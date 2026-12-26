import SphericalDesigns.Orbits.Finite.Degree080.Inputs

namespace SphericalDesigns.Orbits.Degree080
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows219 : Fast.Chunk cfg 219 7 :=
  Fast.Band.valid (r:=3) (k:=7) (s:=1) (by decide +kernel)
theorem rows226 : Fast.Chunk cfg 226 7 :=
  Fast.Band.valid (r:=3) (k:=14) (s:=1) (by decide +kernel)
theorem rows233 : Fast.Chunk cfg 233 7 :=
  Fast.Band.valid (r:=3) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree080
