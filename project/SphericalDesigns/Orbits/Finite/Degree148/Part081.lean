import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows243 : Fast.Chunk cfg 243 1 :=
  Fast.Band.valid (r:=1) (k:=95) (s:=1) (by decide +kernel)
theorem rows244 : Fast.Chunk cfg 244 1 :=
  Fast.Band.valid (r:=1) (k:=96) (s:=1) (by decide +kernel)
theorem rows245 : Fast.Chunk cfg 245 1 :=
  Fast.Band.valid (r:=1) (k:=97) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
