import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows450 : Fast.Chunk cfg 450 1 :=
  Fast.Band.valid (r:=3) (k:=76) (s:=1) (by decide +kernel)
theorem rows451 : Fast.Chunk cfg 451 1 :=
  Fast.Band.valid (r:=3) (k:=77) (s:=1) (by decide +kernel)
theorem rows452 : Fast.Chunk cfg 452 1 :=
  Fast.Band.valid (r:=3) (k:=78) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
