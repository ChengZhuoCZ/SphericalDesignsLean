import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows690 : Fast.Chunk cfg 690 1 :=
  Fast.Band.valid (r:=6) (k:=61) (s:=1) (by decide +kernel)
theorem rows691 : Fast.Chunk cfg 691 1 :=
  Fast.Band.valid (r:=6) (k:=62) (s:=1) (by decide +kernel)
theorem rows692 : Fast.Chunk cfg 692 1 :=
  Fast.Band.valid (r:=6) (k:=63) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
