import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows681 : Fast.Chunk cfg 681 1 :=
  Fast.Band.valid (r:=6) (k:=40) (s:=1) (by decide +kernel)
theorem rows682 : Fast.Chunk cfg 682 1 :=
  Fast.Band.valid (r:=6) (k:=41) (s:=1) (by decide +kernel)
theorem rows683 : Fast.Chunk cfg 683 1 :=
  Fast.Band.valid (r:=6) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
