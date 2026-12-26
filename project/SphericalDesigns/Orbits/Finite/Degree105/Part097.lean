import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows569 : Fast.Chunk cfg 569 2 :=
  Fast.Band.valid (r:=14) (k:=20) (s:=2) (by decide +kernel)
theorem rows571 : Fast.Chunk cfg 571 2 :=
  Fast.Band.valid (r:=14) (k:=24) (s:=2) (by decide +kernel)
theorem rows573 : Fast.Chunk cfg 573 2 :=
  Fast.Band.valid (r:=14) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
