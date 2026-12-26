import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows990 : Fast.Chunk cfg 990 1 :=
  Fast.Band.valid (r:=17) (k:=44) (s:=2) (by decide +kernel)
theorem rows991 : Fast.Chunk cfg 991 1 :=
  Fast.Band.valid (r:=17) (k:=46) (s:=2) (by decide +kernel)
theorem rows992 : Fast.Chunk cfg 992 1 :=
  Fast.Band.valid (r:=17) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
