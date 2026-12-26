import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows736 : Fast.Chunk cfg 736 2 :=
  Fast.Band.valid (r:=9) (k:=8) (s:=1) (by decide +kernel)
theorem rows738 : Fast.Chunk cfg 738 2 :=
  Fast.Band.valid (r:=9) (k:=10) (s:=1) (by decide +kernel)
theorem rows740 : Fast.Chunk cfg 740 2 :=
  Fast.Band.valid (r:=9) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
