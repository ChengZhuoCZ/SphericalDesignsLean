import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows581 : Fast.Chunk cfg 581 2 :=
  Fast.Band.valid (r:=13) (k:=20) (s:=2) (by decide +kernel)
theorem rows583 : Fast.Chunk cfg 583 2 :=
  Fast.Band.valid (r:=13) (k:=24) (s:=2) (by decide +kernel)
theorem rows585 : Fast.Chunk cfg 585 2 :=
  Fast.Band.valid (r:=13) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
