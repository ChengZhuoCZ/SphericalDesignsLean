import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows736 : Fast.Chunk cfg 736 2 :=
  Fast.Band.valid (r:=9) (k:=26) (s:=1) (by decide +kernel)
theorem rows738 : Fast.Chunk cfg 738 1 :=
  Fast.Band.valid (r:=9) (k:=28) (s:=1) (by decide +kernel)
theorem rows739 : Fast.Chunk cfg 739 2 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
