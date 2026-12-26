import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows864 : Fast.Chunk cfg 864 1 :=
  Fast.Band.valid (r:=21) (k:=8) (s:=2) (by decide +kernel)
theorem rows865 : Fast.Chunk cfg 865 1 :=
  Fast.Band.valid (r:=21) (k:=10) (s:=2) (by decide +kernel)
theorem rows866 : Fast.Chunk cfg 866 1 :=
  Fast.Band.valid (r:=21) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
