import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows774 : Fast.Chunk cfg 774 1 :=
  Fast.Band.valid (r:=7) (k:=12) (s:=1) (by decide +kernel)
theorem rows775 : Fast.Chunk cfg 775 1 :=
  Fast.Band.valid (r:=7) (k:=13) (s:=1) (by decide +kernel)
theorem rows776 : Fast.Chunk cfg 776 1 :=
  Fast.Band.valid (r:=7) (k:=14) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
