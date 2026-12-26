import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows270 : Fast.Chunk cfg 270 1 :=
  Fast.Band.valid (r:=2) (k:=13) (s:=1) (by decide +kernel)
theorem rows271 : Fast.Chunk cfg 271 1 :=
  Fast.Band.valid (r:=2) (k:=14) (s:=1) (by decide +kernel)
theorem rows272 : Fast.Chunk cfg 272 1 :=
  Fast.Band.valid (r:=2) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
