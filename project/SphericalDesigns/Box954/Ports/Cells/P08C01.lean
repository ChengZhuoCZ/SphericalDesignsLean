import SphericalDesigns.Box954.Ports.Chunk
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxHeartbeats 0
set_option maxRecDepth 8000
private theorem chunk0 : slice (capTerm 8 1) 0 16=4012047:=by decide +kernel
private theorem chunk1 : slice (capTerm 8 1) 16 16=42795168:=by decide +kernel
private theorem chunk2 : slice (capTerm 8 1) 32 16=294662563:=by decide +kernel
private theorem chunk3 : slice (capTerm 8 1) 48 16=7596142320:=by decide +kernel
private theorem chunk4 : slice (capTerm 8 1) 64 16=410736877889:=by decide +kernel
private theorem chunk5 : slice (capTerm 8 1) 80 16=16862953167411:=by decide +kernel
private theorem chunk6 : slice (capTerm 8 1) 96 16=148978123817627:=by decide +kernel
private theorem chunk7 : slice (capTerm 8 1) 112 16=148450413177721:=by decide +kernel
private theorem chunk8 : slice (capTerm 8 1) 128 16=0:=by decide +kernel
private theorem chunk9 : slice (capTerm 8 1) 144 16=0:=by decide +kernel
private theorem chunk10 : slice (capTerm 8 1) 160 16=0:=by decide +kernel
private theorem chunk11 : slice (capTerm 8 1) 176 16=0:=by decide +kernel
private theorem chunk12 : slice (capTerm 8 1) 192 16=0:=by decide +kernel
private theorem chunk13 : slice (capTerm 8 1) 208 16=0:=by decide +kernel
private theorem chunk14 : slice (capTerm 8 1) 224 16=0:=by decide +kernel
private theorem chunk15 : slice (capTerm 8 1) 240 10=0:=by decide +kernel
theorem P08C01:Stripe (ineqCap 8) 1 1:=by
 intro i
 have eq:i.val=0:=by omega
 rw[eq,Nat.add_zero];unfold ineqCap;rw[cap_source]
 exact ((slice_merge (slice_merge (slice_merge (slice_merge chunk0 chunk1) (slice_merge chunk2 chunk3)) (slice_merge (slice_merge chunk4 chunk5) (slice_merge chunk6 chunk7))) (slice_merge (slice_merge (slice_merge chunk8 chunk9) (slice_merge chunk10 chunk11)) (slice_merge (slice_merge chunk12 chunk13) (slice_merge chunk14 chunk15))))).trans (by decide +kernel)
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
