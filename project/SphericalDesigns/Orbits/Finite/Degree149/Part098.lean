import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows583 : Fast.Chunk cfg 583 1 :=
  Fast.Band.valid (r:=12) (k:=28) (s:=2) (by decide +kernel)
theorem rows584 : Fast.Chunk cfg 584 2 :=
  Fast.Band.valid (r:=13) (k:=0) (s:=2) (by decide +kernel)
theorem rows586 : Fast.Chunk cfg 586 2 :=
  Fast.Band.valid (r:=13) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
