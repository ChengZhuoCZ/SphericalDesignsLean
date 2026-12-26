import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows600 : Fast.Chunk cfg 600 1 :=
  Fast.Band.valid (r:=4) (k:=65) (s:=1) (by decide +kernel)
theorem rows601 : Fast.Chunk cfg 601 1 :=
  Fast.Band.valid (r:=4) (k:=66) (s:=1) (by decide +kernel)
theorem rows602 : Fast.Chunk cfg 602 1 :=
  Fast.Band.valid (r:=4) (k:=67) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
