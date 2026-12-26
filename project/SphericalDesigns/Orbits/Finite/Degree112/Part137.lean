import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows812 : Fast.Chunk cfg 812 2 :=
  Fast.Band.valid (r:=11) (k:=10) (s:=1) (by decide +kernel)
theorem rows814 : Fast.Chunk cfg 814 2 :=
  Fast.Band.valid (r:=11) (k:=12) (s:=1) (by decide +kernel)
theorem rows816 : Fast.Chunk cfg 816 2 :=
  Fast.Band.valid (r:=11) (k:=14) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
