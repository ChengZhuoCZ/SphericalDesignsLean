import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1026 : Fast.Chunk cfg 1026 1 :=
  Fast.Band.valid (r:=8) (k:=75) (s:=1) (by decide +kernel)
theorem rows1027 : Fast.Chunk cfg 1027 1 :=
  Fast.Band.valid (r:=8) (k:=76) (s:=1) (by decide +kernel)
theorem rows1028 : Fast.Chunk cfg 1028 1 :=
  Fast.Band.valid (r:=8) (k:=77) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
