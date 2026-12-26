import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows30 : Fast.Chunk cfg 30 2 :=
  Fast.Band.valid (r:=0) (k:=62) (s:=2) (by decide +kernel)
theorem rows32 : Fast.Chunk cfg 32 2 :=
  Fast.Band.valid (r:=0) (k:=66) (s:=2) (by decide +kernel)
theorem rows34 : Fast.Chunk cfg 34 2 :=
  Fast.Band.valid (r:=0) (k:=70) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127
