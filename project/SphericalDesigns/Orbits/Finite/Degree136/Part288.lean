import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows864 : Fast.Chunk cfg 864 1 :=
  Fast.Band.valid (r:=7) (k:=74) (s:=1) (by decide +kernel)
theorem rows865 : Fast.Chunk cfg 865 1 :=
  Fast.Band.valid (r:=7) (k:=75) (s:=1) (by decide +kernel)
theorem rows866 : Fast.Chunk cfg 866 1 :=
  Fast.Band.valid (r:=7) (k:=76) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
