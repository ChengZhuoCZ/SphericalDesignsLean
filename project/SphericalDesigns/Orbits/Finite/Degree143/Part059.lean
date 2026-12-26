import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows353 : Fast.Chunk cfg 353 2 :=
  Fast.Band.valid (r:=5) (k:=68) (s:=2) (by decide +kernel)
theorem rows355 : Fast.Chunk cfg 355 2 :=
  Fast.Band.valid (r:=5) (k:=72) (s:=2) (by decide +kernel)
theorem rows357 : Fast.Chunk cfg 357 2 :=
  Fast.Band.valid (r:=5) (k:=76) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
