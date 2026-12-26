import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows561 : Fast.Chunk cfg 561 1 :=
  Fast.Band.valid (r:=4) (k:=78) (s:=1) (by decide +kernel)
theorem rows562 : Fast.Chunk cfg 562 1 :=
  Fast.Band.valid (r:=4) (k:=79) (s:=1) (by decide +kernel)
theorem rows563 : Fast.Chunk cfg 563 1 :=
  Fast.Band.valid (r:=4) (k:=80) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
