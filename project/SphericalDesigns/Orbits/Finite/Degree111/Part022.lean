import SphericalDesigns.Orbits.Finite.Degree111.Inputs

namespace SphericalDesigns.Orbits.Degree111
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows263 : Fast.Chunk cfg 263 4 :=
  Fast.Band.valid (r:=5) (k:=48) (s:=2) (by decide +kernel)
theorem rows267 : Fast.Chunk cfg 267 4 :=
  Fast.Band.valid (r:=5) (k:=56) (s:=2) (by decide +kernel)
theorem rows271 : Fast.Chunk cfg 271 4 :=
  Fast.Band.valid (r:=5) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree111
