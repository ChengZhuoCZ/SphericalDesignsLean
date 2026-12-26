import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows698 : Fast.Chunk cfg 698 2 :=
  Fast.Band.valid (r:=11) (k:=6) (s:=1) (by decide +kernel)
theorem rows700 : Fast.Chunk cfg 700 2 :=
  Fast.Band.valid (r:=11) (k:=8) (s:=1) (by decide +kernel)
theorem rows702 : Fast.Chunk cfg 702 2 :=
  Fast.Band.valid (r:=11) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
