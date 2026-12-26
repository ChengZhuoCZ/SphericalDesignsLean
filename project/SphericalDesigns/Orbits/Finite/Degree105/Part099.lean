import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows581 : Fast.Chunk cfg 581 2 :=
  Fast.Band.valid (r:=14) (k:=44) (s:=2) (by decide +kernel)
theorem rows583 : Fast.Chunk cfg 583 1 :=
  Fast.Band.valid (r:=14) (k:=48) (s:=2) (by decide +kernel)
theorem rows584 : Fast.Chunk cfg 584 2 :=
  Fast.Band.valid (r:=15) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
