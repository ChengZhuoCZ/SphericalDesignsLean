import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows393 : Fast.Chunk cfg 393 1 :=
  Fast.Band.valid (r:=3) (k:=37) (s:=1) (by decide +kernel)
theorem rows394 : Fast.Chunk cfg 394 1 :=
  Fast.Band.valid (r:=3) (k:=38) (s:=1) (by decide +kernel)
theorem rows395 : Fast.Chunk cfg 395 1 :=
  Fast.Band.valid (r:=3) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
