import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows340 : Fast.Chunk cfg 340 5 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=2) (by decide +kernel)
theorem rows345 : Fast.Chunk cfg 345 5 :=
  Fast.Band.valid (r:=11) (k:=10) (s:=2) (by decide +kernel)
theorem rows350 : Fast.Chunk cfg 350 5 :=
  Fast.Band.valid (r:=11) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
