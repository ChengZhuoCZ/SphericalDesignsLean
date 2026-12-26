import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows621 : Fast.Chunk cfg 621 1 :=
  Fast.Band.valid (r:=12) (k:=44) (s:=2) (by decide +kernel)
theorem rows622 : Fast.Chunk cfg 622 1 :=
  Fast.Band.valid (r:=12) (k:=46) (s:=2) (by decide +kernel)
theorem rows623 : Fast.Chunk cfg 623 1 :=
  Fast.Band.valid (r:=12) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
