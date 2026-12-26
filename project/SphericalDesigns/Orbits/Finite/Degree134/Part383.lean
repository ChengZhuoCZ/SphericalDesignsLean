import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1149 : Fast.Chunk cfg 1149 1 :=
  Fast.Band.valid (r:=13) (k:=19) (s:=1) (by decide +kernel)
theorem rows1150 : Fast.Chunk cfg 1150 1 :=
  Fast.Band.valid (r:=13) (k:=20) (s:=1) (by decide +kernel)
theorem rows1151 : Fast.Chunk cfg 1151 1 :=
  Fast.Band.valid (r:=13) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
