import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows990 : Fast.Chunk cfg 990 1 :=
  Fast.Band.valid (r:=13) (k:=16) (s:=1) (by decide +kernel)
theorem rows991 : Fast.Chunk cfg 991 1 :=
  Fast.Band.valid (r:=13) (k:=17) (s:=1) (by decide +kernel)
theorem rows992 : Fast.Chunk cfg 992 1 :=
  Fast.Band.valid (r:=13) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
