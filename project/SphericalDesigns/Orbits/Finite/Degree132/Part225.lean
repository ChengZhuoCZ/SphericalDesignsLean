import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows675 : Fast.Chunk cfg 675 1 :=
  Fast.Band.valid (r:=5) (k:=91) (s:=1) (by decide +kernel)
theorem rows676 : Fast.Chunk cfg 676 1 :=
  Fast.Band.valid (r:=5) (k:=92) (s:=1) (by decide +kernel)
theorem rows677 : Fast.Chunk cfg 677 1 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
