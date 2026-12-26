import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1251 : Fast.Chunk cfg 1251 1 :=
  Fast.Band.valid (r:=13) (k:=17) (s:=1) (by decide +kernel)
theorem rows1252 : Fast.Chunk cfg 1252 1 :=
  Fast.Band.valid (r:=13) (k:=18) (s:=1) (by decide +kernel)
theorem rows1253 : Fast.Chunk cfg 1253 1 :=
  Fast.Band.valid (r:=13) (k:=19) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
