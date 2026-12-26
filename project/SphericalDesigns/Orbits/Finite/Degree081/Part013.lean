import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows189 : Fast.Chunk cfg 189 5 :=
  Fast.Band.valid (r:=5) (k:=10) (s:=2) (by decide +kernel)
theorem rows194 : Fast.Chunk cfg 194 5 :=
  Fast.Band.valid (r:=5) (k:=20) (s:=2) (by decide +kernel)
theorem rows199 : Fast.Chunk cfg 199 5 :=
  Fast.Band.valid (r:=5) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
