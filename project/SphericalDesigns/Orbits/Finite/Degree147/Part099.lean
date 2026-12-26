import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows297 : Fast.Chunk cfg 297 1 :=
  Fast.Band.valid (r:=4) (k:=52) (s:=2) (by decide +kernel)
theorem rows298 : Fast.Chunk cfg 298 1 :=
  Fast.Band.valid (r:=4) (k:=54) (s:=2) (by decide +kernel)
theorem rows299 : Fast.Chunk cfg 299 1 :=
  Fast.Band.valid (r:=4) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147
