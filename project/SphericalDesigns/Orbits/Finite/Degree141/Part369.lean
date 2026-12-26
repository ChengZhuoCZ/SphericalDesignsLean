import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1107 : Fast.Chunk cfg 1107 1 :=
  Fast.Band.valid (r:=22) (k:=16) (s:=2) (by decide +kernel)
theorem rows1108 : Fast.Chunk cfg 1108 1 :=
  Fast.Band.valid (r:=22) (k:=18) (s:=2) (by decide +kernel)
theorem rows1109 : Fast.Chunk cfg 1109 1 :=
  Fast.Band.valid (r:=22) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
