import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows927 : Fast.Chunk cfg 927 1 :=
  Fast.Band.valid (r:=9) (k:=37) (s:=1) (by decide +kernel)
theorem rows928 : Fast.Chunk cfg 928 1 :=
  Fast.Band.valid (r:=9) (k:=38) (s:=1) (by decide +kernel)
theorem rows929 : Fast.Chunk cfg 929 1 :=
  Fast.Band.valid (r:=9) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
