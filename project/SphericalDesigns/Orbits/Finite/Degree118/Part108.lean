import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows642 : Fast.Chunk cfg 642 2 :=
  Fast.Band.valid (r:=7) (k:=20) (s:=1) (by decide +kernel)
theorem rows644 : Fast.Chunk cfg 644 2 :=
  Fast.Band.valid (r:=7) (k:=22) (s:=1) (by decide +kernel)
theorem rows646 : Fast.Chunk cfg 646 2 :=
  Fast.Band.valid (r:=7) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
