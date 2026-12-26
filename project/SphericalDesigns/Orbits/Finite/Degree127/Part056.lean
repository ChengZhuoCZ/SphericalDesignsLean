import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows335 : Fast.Chunk cfg 335 2 :=
  Fast.Band.valid (r:=6) (k:=24) (s:=2) (by decide +kernel)
theorem rows337 : Fast.Chunk cfg 337 2 :=
  Fast.Band.valid (r:=6) (k:=28) (s:=2) (by decide +kernel)
theorem rows339 : Fast.Chunk cfg 339 2 :=
  Fast.Band.valid (r:=6) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127
