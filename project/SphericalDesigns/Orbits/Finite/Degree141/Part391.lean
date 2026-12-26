import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1173 : Fast.Chunk cfg 1173 1 :=
  Fast.Band.valid (r:=24) (k:=44) (s:=2) (by decide +kernel)
theorem rows1174 : Fast.Chunk cfg 1174 1 :=
  Fast.Band.valid (r:=25) (k:=0) (s:=2) (by decide +kernel)
theorem rows1175 : Fast.Chunk cfg 1175 1 :=
  Fast.Band.valid (r:=25) (k:=2) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
