import SphericalDesigns.WindowFiber.Cert
namespace SphericalDesigns.Wind
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem leafD12: passDiag (diagBox 12)=true:=by decide +kernel
theorem leafD13: passDiag (diagBox 13)=true:=by decide +kernel
theorem leafD14: passDiag (diagBox 14)=true:=by decide +kernel
theorem leafD15: passDiag (diagBox 15)=true:=by decide +kernel
end SphericalDesigns.Wind
