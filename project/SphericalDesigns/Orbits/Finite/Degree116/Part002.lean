import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows6 : Fast.Chunk cfg 6 1 :=
  Fast.Band.valid (r:=0) (k:=7) (s:=1) (by decide +kernel)
theorem rows7 : Fast.Chunk cfg 7 1 :=
  Fast.Band.valid (r:=0) (k:=8) (s:=1) (by decide +kernel)
theorem rows8 : Fast.Chunk cfg 8 1 :=
  Fast.Band.valid (r:=0) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
