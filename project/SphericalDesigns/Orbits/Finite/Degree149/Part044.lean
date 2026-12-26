import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows263 : Fast.Chunk cfg 263 2 :=
  Fast.Band.valid (r:=3) (k:=108) (s:=2) (by decide +kernel)
theorem rows265 : Fast.Chunk cfg 265 2 :=
  Fast.Band.valid (r:=3) (k:=112) (s:=2) (by decide +kernel)
theorem rows267 : Fast.Chunk cfg 267 2 :=
  Fast.Band.valid (r:=3) (k:=116) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
