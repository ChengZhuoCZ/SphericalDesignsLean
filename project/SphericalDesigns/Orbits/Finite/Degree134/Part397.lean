import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1191 : Fast.Chunk cfg 1191 1 :=
  Fast.Band.valid (r:=15) (k:=7) (s:=1) (by decide +kernel)
theorem rows1192 : Fast.Chunk cfg 1192 1 :=
  Fast.Band.valid (r:=15) (k:=8) (s:=1) (by decide +kernel)
theorem rows1193 : Fast.Chunk cfg 1193 1 :=
  Fast.Band.valid (r:=15) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
