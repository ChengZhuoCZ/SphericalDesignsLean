import SphericalDesigns.Orbits.Finite.Degree082.Inputs

namespace SphericalDesigns.Orbits.Degree082
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows117 : Fast.Chunk cfg 117 5 :=
  Fast.Band.valid (r:=1) (k:=35) (s:=1) (by decide +kernel)
theorem rows122 : Fast.Chunk cfg 122 5 :=
  Fast.Band.valid (r:=1) (k:=40) (s:=1) (by decide +kernel)
theorem rows127 : Fast.Chunk cfg 127 5 :=
  Fast.Band.valid (r:=1) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree082
