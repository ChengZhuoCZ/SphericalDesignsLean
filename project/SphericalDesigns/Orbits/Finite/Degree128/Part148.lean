import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows444 : Fast.Chunk cfg 444 1 :=
  Fast.Band.valid (r:=3) (k:=88) (s:=1) (by decide +kernel)
theorem rows445 : Fast.Chunk cfg 445 1 :=
  Fast.Band.valid (r:=3) (k:=89) (s:=1) (by decide +kernel)
theorem rows446 : Fast.Chunk cfg 446 1 :=
  Fast.Band.valid (r:=3) (k:=90) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
