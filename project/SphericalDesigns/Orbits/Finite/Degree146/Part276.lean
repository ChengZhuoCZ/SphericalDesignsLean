import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows828 : Fast.Chunk cfg 828 1 :=
  Fast.Band.valid (r:=6) (k:=67) (s:=1) (by decide +kernel)
theorem rows829 : Fast.Chunk cfg 829 1 :=
  Fast.Band.valid (r:=6) (k:=68) (s:=1) (by decide +kernel)
theorem rows830 : Fast.Chunk cfg 830 1 :=
  Fast.Band.valid (r:=6) (k:=69) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
