import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows864 : Fast.Chunk cfg 864 1 :=
  Fast.Band.valid (r:=9) (k:=46) (s:=1) (by decide +kernel)
theorem rows865 : Fast.Chunk cfg 865 1 :=
  Fast.Band.valid (r:=9) (k:=47) (s:=1) (by decide +kernel)
theorem rows866 : Fast.Chunk cfg 866 1 :=
  Fast.Band.valid (r:=9) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
