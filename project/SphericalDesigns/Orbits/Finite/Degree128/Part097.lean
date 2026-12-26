import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows291 : Fast.Chunk cfg 291 1 :=
  Fast.Band.valid (r:=2) (k:=44) (s:=1) (by decide +kernel)
theorem rows292 : Fast.Chunk cfg 292 1 :=
  Fast.Band.valid (r:=2) (k:=45) (s:=1) (by decide +kernel)
theorem rows293 : Fast.Chunk cfg 293 1 :=
  Fast.Band.valid (r:=2) (k:=46) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
