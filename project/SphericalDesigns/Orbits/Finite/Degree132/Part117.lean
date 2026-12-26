import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows351 : Fast.Chunk cfg 351 1 :=
  Fast.Band.valid (r:=2) (k:=94) (s:=1) (by decide +kernel)
theorem rows352 : Fast.Chunk cfg 352 1 :=
  Fast.Band.valid (r:=2) (k:=95) (s:=1) (by decide +kernel)
theorem rows353 : Fast.Chunk cfg 353 1 :=
  Fast.Band.valid (r:=2) (k:=96) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
