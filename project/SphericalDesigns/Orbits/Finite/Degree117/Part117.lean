import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows351 : Fast.Chunk cfg 351 1 :=
  Fast.Band.valid (r:=6) (k:=56) (s:=2) (by decide +kernel)
theorem rows352 : Fast.Chunk cfg 352 1 :=
  Fast.Band.valid (r:=6) (k:=58) (s:=2) (by decide +kernel)
theorem rows353 : Fast.Chunk cfg 353 1 :=
  Fast.Band.valid (r:=6) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
