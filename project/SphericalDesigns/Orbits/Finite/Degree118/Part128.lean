import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows758 : Fast.Chunk cfg 758 2 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=1) (by decide +kernel)
theorem rows760 : Fast.Chunk cfg 760 2 :=
  Fast.Band.valid (r:=11) (k:=2) (s:=1) (by decide +kernel)
theorem rows762 : Fast.Chunk cfg 762 2 :=
  Fast.Band.valid (r:=11) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
