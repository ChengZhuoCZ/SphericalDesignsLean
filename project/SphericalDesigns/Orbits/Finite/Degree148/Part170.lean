import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows510 : Fast.Chunk cfg 510 1 :=
  Fast.Band.valid (r:=3) (k:=94) (s:=1) (by decide +kernel)
theorem rows511 : Fast.Chunk cfg 511 1 :=
  Fast.Band.valid (r:=3) (k:=95) (s:=1) (by decide +kernel)
theorem rows512 : Fast.Chunk cfg 512 1 :=
  Fast.Band.valid (r:=3) (k:=96) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
