import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1107 : Fast.Chunk cfg 1107 1 :=
  Fast.Band.valid (r:=11) (k:=41) (s:=1) (by decide +kernel)
theorem rows1108 : Fast.Chunk cfg 1108 1 :=
  Fast.Band.valid (r:=11) (k:=42) (s:=1) (by decide +kernel)
theorem rows1109 : Fast.Chunk cfg 1109 1 :=
  Fast.Band.valid (r:=11) (k:=43) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
