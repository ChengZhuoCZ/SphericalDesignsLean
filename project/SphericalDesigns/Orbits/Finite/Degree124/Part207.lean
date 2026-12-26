import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows621 : Fast.Chunk cfg 621 1 :=
  Fast.Band.valid (r:=5) (k:=77) (s:=1) (by decide +kernel)
theorem rows622 : Fast.Chunk cfg 622 1 :=
  Fast.Band.valid (r:=5) (k:=78) (s:=1) (by decide +kernel)
theorem rows623 : Fast.Chunk cfg 623 1 :=
  Fast.Band.valid (r:=5) (k:=79) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
