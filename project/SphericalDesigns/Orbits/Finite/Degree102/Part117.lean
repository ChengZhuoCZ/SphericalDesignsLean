import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows692 : Fast.Chunk cfg 692 2 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=1) (by decide +kernel)
theorem rows694 : Fast.Chunk cfg 694 2 :=
  Fast.Band.valid (r:=11) (k:=2) (s:=1) (by decide +kernel)
theorem rows696 : Fast.Chunk cfg 696 2 :=
  Fast.Band.valid (r:=11) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
