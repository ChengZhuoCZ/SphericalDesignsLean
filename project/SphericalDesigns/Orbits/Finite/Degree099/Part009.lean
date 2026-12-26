import SphericalDesigns.Orbits.Finite.Degree099.Inputs

namespace SphericalDesigns.Orbits.Degree099
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows183 : Fast.Chunk cfg 183 7 :=
  Fast.Band.valid (r:=4) (k:=28) (s:=2) (by decide +kernel)
theorem rows190 : Fast.Chunk cfg 190 7 :=
  Fast.Band.valid (r:=4) (k:=42) (s:=2) (by decide +kernel)
theorem rows197 : Fast.Chunk cfg 197 2 :=
  Fast.Band.valid (r:=4) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree099
