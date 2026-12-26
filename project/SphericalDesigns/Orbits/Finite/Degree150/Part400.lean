import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1200 : Fast.Chunk cfg 1200 1 :=
  Fast.Band.valid (r:=13) (k:=18) (s:=1) (by decide +kernel)
theorem rows1201 : Fast.Chunk cfg 1201 1 :=
  Fast.Band.valid (r:=13) (k:=19) (s:=1) (by decide +kernel)
theorem rows1202 : Fast.Chunk cfg 1202 1 :=
  Fast.Band.valid (r:=13) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
