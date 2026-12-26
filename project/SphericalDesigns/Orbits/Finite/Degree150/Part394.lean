import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1182 : Fast.Chunk cfg 1182 1 :=
  Fast.Band.valid (r:=13) (k:=0) (s:=1) (by decide +kernel)
theorem rows1183 : Fast.Chunk cfg 1183 1 :=
  Fast.Band.valid (r:=13) (k:=1) (s:=1) (by decide +kernel)
theorem rows1184 : Fast.Chunk cfg 1184 1 :=
  Fast.Band.valid (r:=13) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
