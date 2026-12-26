import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows395 : Fast.Chunk cfg 395 2 :=
  Fast.Band.valid (r:=7) (k:=64) (s:=2) (by decide +kernel)
theorem rows397 : Fast.Chunk cfg 397 2 :=
  Fast.Band.valid (r:=7) (k:=68) (s:=2) (by decide +kernel)
theorem rows399 : Fast.Chunk cfg 399 2 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127
