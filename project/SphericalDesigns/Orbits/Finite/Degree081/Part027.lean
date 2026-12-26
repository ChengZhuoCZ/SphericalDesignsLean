import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows381 : Fast.Chunk cfg 381 5 :=
  Fast.Band.valid (r:=13) (k:=10) (s:=2) (by decide +kernel)
theorem rows386 : Fast.Chunk cfg 386 5 :=
  Fast.Band.valid (r:=13) (k:=20) (s:=2) (by decide +kernel)
theorem rows391 : Fast.Chunk cfg 391 5 :=
  Fast.Band.valid (r:=14) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
