import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows690 : Fast.Chunk cfg 690 1 :=
  Fast.Band.valid (r:=10) (k:=102) (s:=2) (by decide +kernel)
theorem rows691 : Fast.Chunk cfg 691 1 :=
  Fast.Band.valid (r:=10) (k:=104) (s:=2) (by decide +kernel)
theorem rows692 : Fast.Chunk cfg 692 1 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
