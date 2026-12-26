import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1191 : Fast.Chunk cfg 1191 1 :=
  Fast.Band.valid (r:=13) (k:=9) (s:=1) (by decide +kernel)
theorem rows1192 : Fast.Chunk cfg 1192 1 :=
  Fast.Band.valid (r:=13) (k:=10) (s:=1) (by decide +kernel)
theorem rows1193 : Fast.Chunk cfg 1193 1 :=
  Fast.Band.valid (r:=13) (k:=11) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
