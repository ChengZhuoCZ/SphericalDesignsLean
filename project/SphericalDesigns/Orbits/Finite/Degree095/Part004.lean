import SphericalDesigns.Orbits.Finite.Degree095.Inputs

namespace SphericalDesigns.Orbits.Degree095
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows71 : Fast.Chunk cfg 71 6 :=
  Fast.Band.valid (r:=1) (k:=48) (s:=2) (by decide +kernel)
theorem rows77 : Fast.Chunk cfg 77 6 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=2) (by decide +kernel)
theorem rows83 : Fast.Chunk cfg 83 6 :=
  Fast.Band.valid (r:=1) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree095
