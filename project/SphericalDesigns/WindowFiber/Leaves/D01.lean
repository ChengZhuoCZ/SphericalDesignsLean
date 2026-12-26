import SphericalDesigns.WindowFiber.Cert
namespace SphericalDesigns.Wind
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem leafD04: passDiag (diagBox 4)=true:=by decide +kernel
theorem leafD05: passDiag (diagBox 5)=true:=by decide +kernel
theorem leafD06: passDiag (diagBox 6)=true:=by decide +kernel
theorem leafD07: passDiag (diagBox 7)=true:=by decide +kernel
end SphericalDesigns.Wind
