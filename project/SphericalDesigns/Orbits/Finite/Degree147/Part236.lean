import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows708 : Fast.Chunk cfg 708 1 :=
  Fast.Band.valid (r:=16) (k:=10) (s:=2) (by decide +kernel)
theorem rows709 : Fast.Chunk cfg 709 1 :=
  Fast.Band.valid (r:=16) (k:=12) (s:=2) (by decide +kernel)
theorem rows710 : Fast.Chunk cfg 710 1 :=
  Fast.Band.valid (r:=16) (k:=14) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147
