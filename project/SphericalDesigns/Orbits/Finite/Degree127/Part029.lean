import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows173 : Fast.Chunk cfg 173 2 :=
  Fast.Band.valid (r:=2) (k:=100) (s:=2) (by decide +kernel)
theorem rows175 : Fast.Chunk cfg 175 2 :=
  Fast.Band.valid (r:=2) (k:=104) (s:=2) (by decide +kernel)
theorem rows177 : Fast.Chunk cfg 177 2 :=
  Fast.Band.valid (r:=2) (k:=108) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127
