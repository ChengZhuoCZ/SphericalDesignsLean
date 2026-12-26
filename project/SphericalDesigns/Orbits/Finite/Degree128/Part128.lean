import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows384 : Fast.Chunk cfg 384 1 :=
  Fast.Band.valid (r:=3) (k:=28) (s:=1) (by decide +kernel)
theorem rows385 : Fast.Chunk cfg 385 1 :=
  Fast.Band.valid (r:=3) (k:=29) (s:=1) (by decide +kernel)
theorem rows386 : Fast.Chunk cfg 386 1 :=
  Fast.Band.valid (r:=3) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
