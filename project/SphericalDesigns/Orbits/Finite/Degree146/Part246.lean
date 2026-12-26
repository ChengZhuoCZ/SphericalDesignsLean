import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows738 : Fast.Chunk cfg 738 1 :=
  Fast.Band.valid (r:=5) (k:=84) (s:=1) (by decide +kernel)
theorem rows739 : Fast.Chunk cfg 739 1 :=
  Fast.Band.valid (r:=5) (k:=85) (s:=1) (by decide +kernel)
theorem rows740 : Fast.Chunk cfg 740 1 :=
  Fast.Band.valid (r:=5) (k:=86) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
