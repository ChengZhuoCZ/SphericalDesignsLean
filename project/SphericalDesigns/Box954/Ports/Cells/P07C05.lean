import SphericalDesigns.Box954.Ports.Chunk
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxHeartbeats 0
set_option maxRecDepth 8000
private theorem chunk0 : slice (capTerm 7 5) 0 16=46082259:=by decide +kernel
private theorem chunk1 : slice (capTerm 7 5) 16 16=513640024:=by decide +kernel
private theorem chunk2 : slice (capTerm 7 5) 32 16=4052737979:=by decide +kernel
private theorem chunk3 : slice (capTerm 7 5) 48 16=135722786458:=by decide +kernel
private theorem chunk4 : slice (capTerm 7 5) 64 16=13474777749981:=by decide +kernel
private theorem chunk5 : slice (capTerm 7 5) 80 16=1553560216443314:=by decide +kernel
private theorem chunk6 : slice (capTerm 7 5) 96 16=6125467467377674:=by decide +kernel
private theorem chunk7 : slice (capTerm 7 5) 112 16=6018795119412350:=by decide +kernel
private theorem chunk8 : slice (capTerm 7 5) 128 16=0:=by decide +kernel
private theorem chunk9 : slice (capTerm 7 5) 144 16=0:=by decide +kernel
private theorem chunk10 : slice (capTerm 7 5) 160 16=0:=by decide +kernel
private theorem chunk11 : slice (capTerm 7 5) 176 16=0:=by decide +kernel
private theorem chunk12 : slice (capTerm 7 5) 192 16=0:=by decide +kernel
private theorem chunk13 : slice (capTerm 7 5) 208 16=0:=by decide +kernel
private theorem chunk14 : slice (capTerm 7 5) 224 16=0:=by decide +kernel
private theorem chunk15 : slice (capTerm 7 5) 240 10=0:=by decide +kernel
theorem P07C05:Stripe (ineqCap 7) 5 1:=by
 intro i
 have eq:i.val=0:=by omega
 rw[eq,Nat.add_zero];unfold ineqCap;rw[cap_source]
 exact ((slice_merge (slice_merge (slice_merge (slice_merge chunk0 chunk1) (slice_merge chunk2 chunk3)) (slice_merge (slice_merge chunk4 chunk5) (slice_merge chunk6 chunk7))) (slice_merge (slice_merge (slice_merge chunk8 chunk9) (slice_merge chunk10 chunk11)) (slice_merge (slice_merge chunk12 chunk13) (slice_merge chunk14 chunk15))))).trans (by decide +kernel)
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
