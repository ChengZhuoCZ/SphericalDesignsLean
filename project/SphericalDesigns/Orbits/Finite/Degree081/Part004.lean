import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows60 : Fast.Chunk cfg 60 5 :=
  Fast.Band.valid (r:=1) (k:=40) (s:=2) (by decide +kernel)
theorem rows65 : Fast.Chunk cfg 65 5 :=
  Fast.Band.valid (r:=1) (k:=50) (s:=2) (by decide +kernel)
theorem rows70 : Fast.Chunk cfg 70 5 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
