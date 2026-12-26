import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows555 : Fast.Chunk cfg 555 1 :=
  Fast.Band.valid (r:=4) (k:=20) (s:=1) (by decide +kernel)
theorem rows556 : Fast.Chunk cfg 556 1 :=
  Fast.Band.valid (r:=4) (k:=21) (s:=1) (by decide +kernel)
theorem rows557 : Fast.Chunk cfg 557 1 :=
  Fast.Band.valid (r:=4) (k:=22) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
