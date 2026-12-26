import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows276 : Fast.Chunk cfg 276 1 :=
  Fast.Band.valid (r:=2) (k:=19) (s:=1) (by decide +kernel)
theorem rows277 : Fast.Chunk cfg 277 1 :=
  Fast.Band.valid (r:=2) (k:=20) (s:=1) (by decide +kernel)
theorem rows278 : Fast.Chunk cfg 278 1 :=
  Fast.Band.valid (r:=2) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
