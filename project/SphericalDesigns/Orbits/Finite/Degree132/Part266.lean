import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows798 : Fast.Chunk cfg 798 1 :=
  Fast.Band.valid (r:=7) (k:=36) (s:=1) (by decide +kernel)
theorem rows799 : Fast.Chunk cfg 799 1 :=
  Fast.Band.valid (r:=7) (k:=37) (s:=1) (by decide +kernel)
theorem rows800 : Fast.Chunk cfg 800 1 :=
  Fast.Band.valid (r:=7) (k:=38) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
