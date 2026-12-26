import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows816 : Fast.Chunk cfg 816 1 :=
  Fast.Band.valid (r:=13) (k:=48) (s:=2) (by decide +kernel)
theorem rows817 : Fast.Chunk cfg 817 1 :=
  Fast.Band.valid (r:=13) (k:=50) (s:=2) (by decide +kernel)
theorem rows818 : Fast.Chunk cfg 818 1 :=
  Fast.Band.valid (r:=13) (k:=52) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
