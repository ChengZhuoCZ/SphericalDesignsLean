import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1065 : Fast.Chunk cfg 1065 1 :=
  Fast.Band.valid (r:=9) (k:=31) (s:=1) (by decide +kernel)
theorem rows1066 : Fast.Chunk cfg 1066 1 :=
  Fast.Band.valid (r:=9) (k:=32) (s:=1) (by decide +kernel)
theorem rows1067 : Fast.Chunk cfg 1067 1 :=
  Fast.Band.valid (r:=9) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
