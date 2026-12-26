import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows699 : Fast.Chunk cfg 699 1 :=
  Fast.Band.valid (r:=5) (k:=65) (s:=1) (by decide +kernel)
theorem rows700 : Fast.Chunk cfg 700 1 :=
  Fast.Band.valid (r:=5) (k:=66) (s:=1) (by decide +kernel)
theorem rows701 : Fast.Chunk cfg 701 1 :=
  Fast.Band.valid (r:=5) (k:=67) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
