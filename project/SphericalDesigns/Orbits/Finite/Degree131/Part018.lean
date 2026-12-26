import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows107 : Fast.Chunk cfg 107 2 :=
  Fast.Band.valid (r:=1) (k:=84) (s:=2) (by decide +kernel)
theorem rows109 : Fast.Chunk cfg 109 2 :=
  Fast.Band.valid (r:=1) (k:=88) (s:=2) (by decide +kernel)
theorem rows111 : Fast.Chunk cfg 111 2 :=
  Fast.Band.valid (r:=1) (k:=92) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
