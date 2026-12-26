import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1104 : Fast.Chunk cfg 1104 1 :=
  Fast.Band.valid (r:=10) (k:=45) (s:=1) (by decide +kernel)
theorem rows1105 : Fast.Chunk cfg 1105 1 :=
  Fast.Band.valid (r:=10) (k:=46) (s:=1) (by decide +kernel)
theorem rows1106 : Fast.Chunk cfg 1106 1 :=
  Fast.Band.valid (r:=10) (k:=47) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
