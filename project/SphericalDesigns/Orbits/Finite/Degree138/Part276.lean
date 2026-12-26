import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows828 : Fast.Chunk cfg 828 1 :=
  Fast.Band.valid (r:=7) (k:=66) (s:=1) (by decide +kernel)
theorem rows829 : Fast.Chunk cfg 829 1 :=
  Fast.Band.valid (r:=7) (k:=67) (s:=1) (by decide +kernel)
theorem rows830 : Fast.Chunk cfg 830 1 :=
  Fast.Band.valid (r:=7) (k:=68) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
