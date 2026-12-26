import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows864 : Fast.Chunk cfg 864 1 :=
  Fast.Band.valid (r:=8) (k:=17) (s:=1) (by decide +kernel)
theorem rows865 : Fast.Chunk cfg 865 1 :=
  Fast.Band.valid (r:=8) (k:=18) (s:=1) (by decide +kernel)
theorem rows866 : Fast.Chunk cfg 866 1 :=
  Fast.Band.valid (r:=8) (k:=19) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
