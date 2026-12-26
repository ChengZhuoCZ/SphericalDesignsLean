import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows215 : Fast.Chunk cfg 215 5 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)
theorem rows220 : Fast.Chunk cfg 220 5 :=
  Fast.Band.valid (r:=6) (k:=10) (s:=2) (by decide +kernel)
theorem rows225 : Fast.Chunk cfg 225 5 :=
  Fast.Band.valid (r:=6) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
