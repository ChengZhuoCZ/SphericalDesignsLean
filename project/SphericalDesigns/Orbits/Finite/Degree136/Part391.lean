import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1173 : Fast.Chunk cfg 1173 1 :=
  Fast.Band.valid (r:=13) (k:=17) (s:=1) (by decide +kernel)
theorem rows1174 : Fast.Chunk cfg 1174 1 :=
  Fast.Band.valid (r:=13) (k:=18) (s:=1) (by decide +kernel)
theorem rows1175 : Fast.Chunk cfg 1175 1 :=
  Fast.Band.valid (r:=13) (k:=19) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
