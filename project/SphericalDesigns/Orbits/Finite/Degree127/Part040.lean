import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows239 : Fast.Chunk cfg 239 2 :=
  Fast.Band.valid (r:=4) (k:=16) (s:=2) (by decide +kernel)
theorem rows241 : Fast.Chunk cfg 241 2 :=
  Fast.Band.valid (r:=4) (k:=20) (s:=2) (by decide +kernel)
theorem rows243 : Fast.Chunk cfg 243 2 :=
  Fast.Band.valid (r:=4) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127
