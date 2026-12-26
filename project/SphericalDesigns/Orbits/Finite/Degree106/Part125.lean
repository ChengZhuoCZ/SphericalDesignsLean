import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows740 : Fast.Chunk cfg 740 2 :=
  Fast.Band.valid (r:=11) (k:=4) (s:=1) (by decide +kernel)
theorem rows742 : Fast.Chunk cfg 742 2 :=
  Fast.Band.valid (r:=11) (k:=6) (s:=1) (by decide +kernel)
theorem rows744 : Fast.Chunk cfg 744 2 :=
  Fast.Band.valid (r:=11) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
