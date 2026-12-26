import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows990 : Fast.Chunk cfg 990 1 :=
  Fast.Band.valid (r:=8) (k:=39) (s:=1) (by decide +kernel)
theorem rows991 : Fast.Chunk cfg 991 1 :=
  Fast.Band.valid (r:=8) (k:=40) (s:=1) (by decide +kernel)
theorem rows992 : Fast.Chunk cfg 992 1 :=
  Fast.Band.valid (r:=8) (k:=41) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
