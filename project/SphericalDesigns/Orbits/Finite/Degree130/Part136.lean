import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows408 : Fast.Chunk cfg 408 1 :=
  Fast.Band.valid (r:=3) (k:=46) (s:=1) (by decide +kernel)
theorem rows409 : Fast.Chunk cfg 409 1 :=
  Fast.Band.valid (r:=3) (k:=47) (s:=1) (by decide +kernel)
theorem rows410 : Fast.Chunk cfg 410 1 :=
  Fast.Band.valid (r:=3) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
