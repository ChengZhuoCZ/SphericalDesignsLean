import SphericalDesigns.Orbits.Finite.Degree074.Inputs

namespace SphericalDesigns.Orbits.Degree074
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows81 : Fast.Chunk cfg 81 7 :=
  Fast.Band.valid (r:=1) (k:=7) (s:=1) (by decide +kernel)
theorem rows88 : Fast.Chunk cfg 88 7 :=
  Fast.Band.valid (r:=1) (k:=14) (s:=1) (by decide +kernel)
theorem rows95 : Fast.Chunk cfg 95 7 :=
  Fast.Band.valid (r:=1) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree074
