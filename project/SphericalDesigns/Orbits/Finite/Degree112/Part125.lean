import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows742 : Fast.Chunk cfg 742 2 :=
  Fast.Band.valid (r:=9) (k:=14) (s:=1) (by decide +kernel)
theorem rows744 : Fast.Chunk cfg 744 2 :=
  Fast.Band.valid (r:=9) (k:=16) (s:=1) (by decide +kernel)
theorem rows746 : Fast.Chunk cfg 746 2 :=
  Fast.Band.valid (r:=9) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
