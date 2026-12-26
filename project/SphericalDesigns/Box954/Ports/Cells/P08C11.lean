import SphericalDesigns.Box954.Ports.Chunk
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxHeartbeats 0
set_option maxRecDepth 8000
private theorem chunk0 : slice (capTerm 8 11) 0 16=2900:=by decide +kernel
private theorem chunk1 : slice (capTerm 8 11) 16 16=28342:=by decide +kernel
private theorem chunk2 : slice (capTerm 8 11) 32 16=190138:=by decide +kernel
private theorem chunk3 : slice (capTerm 8 11) 48 16=4782162:=by decide +kernel
private theorem chunk4 : slice (capTerm 8 11) 64 16=252261992:=by decide +kernel
private theorem chunk5 : slice (capTerm 8 11) 80 16=10582147544:=by decide +kernel
private theorem chunk6 : slice (capTerm 8 11) 96 16=93666034182:=by decide +kernel
private theorem chunk7 : slice (capTerm 8 11) 112 16=101295514110:=by decide +kernel
private theorem chunk8 : slice (capTerm 8 11) 128 16=0:=by decide +kernel
private theorem chunk9 : slice (capTerm 8 11) 144 16=0:=by decide +kernel
private theorem chunk10 : slice (capTerm 8 11) 160 16=0:=by decide +kernel
private theorem chunk11 : slice (capTerm 8 11) 176 16=0:=by decide +kernel
private theorem chunk12 : slice (capTerm 8 11) 192 16=0:=by decide +kernel
private theorem chunk13 : slice (capTerm 8 11) 208 16=0:=by decide +kernel
private theorem chunk14 : slice (capTerm 8 11) 224 16=0:=by decide +kernel
private theorem chunk15 : slice (capTerm 8 11) 240 10=0:=by decide +kernel
theorem P08C11:Stripe (ineqCap 8) 11 1:=by
 intro i
 have eq:i.val=0:=by omega
 rw[eq,Nat.add_zero];unfold ineqCap;rw[cap_source]
 exact ((slice_merge (slice_merge (slice_merge (slice_merge chunk0 chunk1) (slice_merge chunk2 chunk3)) (slice_merge (slice_merge chunk4 chunk5) (slice_merge chunk6 chunk7))) (slice_merge (slice_merge (slice_merge chunk8 chunk9) (slice_merge chunk10 chunk11)) (slice_merge (slice_merge chunk12 chunk13) (slice_merge chunk14 chunk15))))).trans (by decide +kernel)
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
