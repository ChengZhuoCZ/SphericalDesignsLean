import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows816 : Fast.Chunk cfg 816 1 :=
  Fast.Band.valid (r:=8) (k:=25) (s:=1) (by decide +kernel)
theorem rows817 : Fast.Chunk cfg 817 1 :=
  Fast.Band.valid (r:=8) (k:=26) (s:=1) (by decide +kernel)
theorem rows818 : Fast.Chunk cfg 818 1 :=
  Fast.Band.valid (r:=8) (k:=27) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
