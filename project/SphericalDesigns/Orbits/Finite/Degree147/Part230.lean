import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows690 : Fast.Chunk cfg 690 1 :=
  Fast.Band.valid (r:=15) (k:=2) (s:=2) (by decide +kernel)
theorem rows691 : Fast.Chunk cfg 691 1 :=
  Fast.Band.valid (r:=15) (k:=4) (s:=2) (by decide +kernel)
theorem rows692 : Fast.Chunk cfg 692 1 :=
  Fast.Band.valid (r:=15) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147
