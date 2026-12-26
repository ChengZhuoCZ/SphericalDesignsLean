import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows263 : Fast.Chunk cfg 263 2 :=
  Fast.Band.valid (r:=2) (k:=36) (s:=1) (by decide +kernel)
theorem rows265 : Fast.Chunk cfg 265 2 :=
  Fast.Band.valid (r:=2) (k:=38) (s:=1) (by decide +kernel)
theorem rows267 : Fast.Chunk cfg 267 2 :=
  Fast.Band.valid (r:=2) (k:=40) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
