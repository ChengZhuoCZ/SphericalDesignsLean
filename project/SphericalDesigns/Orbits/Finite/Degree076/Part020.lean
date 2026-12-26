import SphericalDesigns.Orbits.Finite.Degree076.Inputs

namespace SphericalDesigns.Orbits.Degree076
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows341 : Fast.Chunk cfg 341 6 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=1) (by decide +kernel)
theorem rows347 : Fast.Chunk cfg 347 6 :=
  Fast.Band.valid (r:=6) (k:=6) (s:=1) (by decide +kernel)
theorem rows353 : Fast.Chunk cfg 353 6 :=
  Fast.Band.valid (r:=6) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree076
