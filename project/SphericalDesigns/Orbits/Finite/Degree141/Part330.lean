import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows990 : Fast.Chunk cfg 990 1 :=
  Fast.Band.valid (r:=18) (k:=38) (s:=2) (by decide +kernel)
theorem rows991 : Fast.Chunk cfg 991 1 :=
  Fast.Band.valid (r:=18) (k:=40) (s:=2) (by decide +kernel)
theorem rows992 : Fast.Chunk cfg 992 1 :=
  Fast.Band.valid (r:=18) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
