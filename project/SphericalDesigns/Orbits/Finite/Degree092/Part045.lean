import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows399 : Fast.Chunk cfg 399 3 :=
  Fast.Band.valid (r:=5) (k:=15) (s:=1) (by decide +kernel)
theorem rows402 : Fast.Chunk cfg 402 3 :=
  Fast.Band.valid (r:=5) (k:=18) (s:=1) (by decide +kernel)
theorem rows405 : Fast.Chunk cfg 405 3 :=
  Fast.Band.valid (r:=5) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
