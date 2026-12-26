import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows249 : Fast.Chunk cfg 249 1 :=
  Fast.Band.valid (r:=1) (k:=119) (s:=1) (by decide +kernel)
theorem rows250 : Fast.Chunk cfg 250 1 :=
  Fast.Band.valid (r:=1) (k:=120) (s:=1) (by decide +kernel)
theorem rows251 : Fast.Chunk cfg 251 1 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
