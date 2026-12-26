import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows6 : Fast.Chunk cfg 6 2 :=
  Fast.Band.valid (r:=0) (k:=7) (s:=1) (by decide +kernel)
theorem rows8 : Fast.Chunk cfg 8 2 :=
  Fast.Band.valid (r:=0) (k:=9) (s:=1) (by decide +kernel)
theorem rows10 : Fast.Chunk cfg 10 2 :=
  Fast.Band.valid (r:=0) (k:=11) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
