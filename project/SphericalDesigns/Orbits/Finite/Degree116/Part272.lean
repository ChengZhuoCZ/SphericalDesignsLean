import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows816 : Fast.Chunk cfg 816 1 :=
  Fast.Band.valid (r:=10) (k:=7) (s:=1) (by decide +kernel)
theorem rows817 : Fast.Chunk cfg 817 1 :=
  Fast.Band.valid (r:=10) (k:=8) (s:=1) (by decide +kernel)
theorem rows818 : Fast.Chunk cfg 818 1 :=
  Fast.Band.valid (r:=10) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
