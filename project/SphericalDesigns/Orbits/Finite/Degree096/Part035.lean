import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows314 : Fast.Chunk cfg 314 3 :=
  Fast.Band.valid (r:=3) (k:=48) (s:=1) (by decide +kernel)
theorem rows317 : Fast.Chunk cfg 317 3 :=
  Fast.Band.valid (r:=3) (k:=51) (s:=1) (by decide +kernel)
theorem rows320 : Fast.Chunk cfg 320 3 :=
  Fast.Band.valid (r:=3) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
