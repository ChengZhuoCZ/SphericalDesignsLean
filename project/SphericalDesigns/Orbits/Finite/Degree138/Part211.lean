import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows633 : Fast.Chunk cfg 633 1 :=
  Fast.Band.valid (r:=5) (k:=39) (s:=1) (by decide +kernel)
theorem rows634 : Fast.Chunk cfg 634 1 :=
  Fast.Band.valid (r:=5) (k:=40) (s:=1) (by decide +kernel)
theorem rows635 : Fast.Chunk cfg 635 1 :=
  Fast.Band.valid (r:=5) (k:=41) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
