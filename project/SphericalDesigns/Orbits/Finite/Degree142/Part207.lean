import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows621 : Fast.Chunk cfg 621 1 :=
  Fast.Band.valid (r:=4) (k:=98) (s:=1) (by decide +kernel)
theorem rows622 : Fast.Chunk cfg 622 1 :=
  Fast.Band.valid (r:=4) (k:=99) (s:=1) (by decide +kernel)
theorem rows623 : Fast.Chunk cfg 623 1 :=
  Fast.Band.valid (r:=4) (k:=100) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
