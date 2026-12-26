import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1068 : Fast.Chunk cfg 1068 1 :=
  Fast.Band.valid (r:=20) (k:=58) (s:=2) (by decide +kernel)
theorem rows1069 : Fast.Chunk cfg 1069 1 :=
  Fast.Band.valid (r:=20) (k:=60) (s:=2) (by decide +kernel)
theorem rows1070 : Fast.Chunk cfg 1070 1 :=
  Fast.Band.valid (r:=21) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
