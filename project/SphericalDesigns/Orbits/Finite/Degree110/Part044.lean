import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows263 : Fast.Chunk cfg 263 2 :=
  Fast.Band.valid (r:=2) (k:=52) (s:=1) (by decide +kernel)
theorem rows265 : Fast.Chunk cfg 265 2 :=
  Fast.Band.valid (r:=2) (k:=54) (s:=1) (by decide +kernel)
theorem rows267 : Fast.Chunk cfg 267 2 :=
  Fast.Band.valid (r:=2) (k:=56) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110
