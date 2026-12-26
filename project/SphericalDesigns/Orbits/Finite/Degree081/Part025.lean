import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows355 : Fast.Chunk cfg 355 4 :=
  Fast.Band.valid (r:=11) (k:=30) (s:=2) (by decide +kernel)
theorem rows359 : Fast.Chunk cfg 359 5 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=2) (by decide +kernel)
theorem rows364 : Fast.Chunk cfg 364 5 :=
  Fast.Band.valid (r:=12) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
