import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1104 : Fast.Chunk cfg 1104 1 :=
  Fast.Band.valid (r:=9) (k:=70) (s:=1) (by decide +kernel)
theorem rows1105 : Fast.Chunk cfg 1105 1 :=
  Fast.Band.valid (r:=9) (k:=71) (s:=1) (by decide +kernel)
theorem rows1106 : Fast.Chunk cfg 1106 1 :=
  Fast.Band.valid (r:=9) (k:=72) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
