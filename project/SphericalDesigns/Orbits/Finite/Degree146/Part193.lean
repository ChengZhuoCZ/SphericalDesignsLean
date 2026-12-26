import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows579 : Fast.Chunk cfg 579 1 :=
  Fast.Band.valid (r:=4) (k:=40) (s:=1) (by decide +kernel)
theorem rows580 : Fast.Chunk cfg 580 1 :=
  Fast.Band.valid (r:=4) (k:=41) (s:=1) (by decide +kernel)
theorem rows581 : Fast.Chunk cfg 581 1 :=
  Fast.Band.valid (r:=4) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
