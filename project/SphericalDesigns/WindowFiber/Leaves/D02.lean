import SphericalDesigns.WindowFiber.Cert
namespace SphericalDesigns.Wind
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem leafD08: passDiag (diagBox 8)=true:=by decide +kernel
theorem leafD09: passDiag (diagBox 9)=true:=by decide +kernel
theorem leafD10: passDiag (diagBox 10)=true:=by decide +kernel
theorem leafD11: passDiag (diagBox 11)=true:=by decide +kernel
end SphericalDesigns.Wind
