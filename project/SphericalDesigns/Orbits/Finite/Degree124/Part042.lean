import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows126 : Fast.Chunk cfg 126 1 :=
  Fast.Band.valid (r:=1) (k:=2) (s:=1) (by decide +kernel)
theorem rows127 : Fast.Chunk cfg 127 1 :=
  Fast.Band.valid (r:=1) (k:=3) (s:=1) (by decide +kernel)
theorem rows128 : Fast.Chunk cfg 128 1 :=
  Fast.Band.valid (r:=1) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
