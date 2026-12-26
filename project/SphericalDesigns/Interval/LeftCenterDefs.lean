import SphericalDesigns.Interval.LastBlock313Entries
namespace SphereCert.Support.Seed313.Endpoint.LastBlock.F313
def nScale (s:Bool):ℤ:=if s then 293 else 313
def nearestLeft (sg z:ℤ):ℤ:=(sg*z+146)/293
def leftCenter (r i:ℕ):ℤ:=nearestLeft (nScale (tag r).east) (center r i)

end SphereCert.Support.Seed313.Endpoint.LastBlock.F313
