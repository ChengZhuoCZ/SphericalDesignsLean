import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows259 : Fast.Chunk cfg 259 5 :=
  Fast.Band.valid (r:=7) (k:=30) (s:=2) (by decide +kernel)
theorem rows264 : Fast.Chunk cfg 264 5 :=
  Fast.Band.valid (r:=7) (k:=40) (s:=2) (by decide +kernel)
theorem rows269 : Fast.Chunk cfg 269 2 :=
  Fast.Band.valid (r:=7) (k:=50) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
