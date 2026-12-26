import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows174 : Fast.Chunk cfg 174 1 :=
  Fast.Band.valid (r:=1) (k:=44) (s:=1) (by decide +kernel)
theorem rows175 : Fast.Chunk cfg 175 1 :=
  Fast.Band.valid (r:=1) (k:=45) (s:=1) (by decide +kernel)
theorem rows176 : Fast.Chunk cfg 176 1 :=
  Fast.Band.valid (r:=1) (k:=46) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
