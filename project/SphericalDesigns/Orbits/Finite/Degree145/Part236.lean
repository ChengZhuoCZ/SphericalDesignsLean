import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows708 : Fast.Chunk cfg 708 1 :=
  Fast.Band.valid (r:=11) (k:=32) (s:=2) (by decide +kernel)
theorem rows709 : Fast.Chunk cfg 709 1 :=
  Fast.Band.valid (r:=11) (k:=34) (s:=2) (by decide +kernel)
theorem rows710 : Fast.Chunk cfg 710 1 :=
  Fast.Band.valid (r:=11) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
