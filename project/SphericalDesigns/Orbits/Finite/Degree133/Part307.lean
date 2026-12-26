import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows921 : Fast.Chunk cfg 921 1 :=
  Fast.Band.valid (r:=18) (k:=44) (s:=2) (by decide +kernel)
theorem rows922 : Fast.Chunk cfg 922 1 :=
  Fast.Band.valid (r:=18) (k:=46) (s:=2) (by decide +kernel)
theorem rows923 : Fast.Chunk cfg 923 1 :=
  Fast.Band.valid (r:=18) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
