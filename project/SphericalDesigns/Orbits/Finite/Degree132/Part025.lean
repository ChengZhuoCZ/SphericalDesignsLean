import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows75 : Fast.Chunk cfg 75 1 :=
  Fast.Band.valid (r:=0) (k:=76) (s:=1) (by decide +kernel)
theorem rows76 : Fast.Chunk cfg 76 1 :=
  Fast.Band.valid (r:=0) (k:=77) (s:=1) (by decide +kernel)
theorem rows77 : Fast.Chunk cfg 77 1 :=
  Fast.Band.valid (r:=0) (k:=78) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
