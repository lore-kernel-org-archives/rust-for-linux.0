Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797292807;
	b=dja+ozlksLeZkg+hgbDTf20VhqGDPfkfloTax6KIfZftRL3g+ScAHUW/O8HlNtn23yzj
	 1haT1KiLH/rGod+NxofgXkkLtRcE4K/87pJ01avu7EZFxtvxtcCy4c7c5/+3SvKKoOkGg
	 N6GjfdMl3EjW1dZlbW1CGe+2HyMr2Zj6gu3NsJRMOxOdiUKudc73oIMpyg73uVrd05IUw
	 EKeedlGnM6jQTD8W3J50dEu7nEr2C1tVS0jGgFpMrlPkRX8NV/ZthTthX0dox98uv3voB
	 VEA6Ofme1P/2jAzQmj7U/Z7xpDz9ZEg/XuTbjHAT4X3v/nPYke4tcqPaj+ZPqDwB3Sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292807;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=A0G4nQxOtEkJJTatEFR/Y62zYOWi++yfTh/emLcUVrU=;
	b=pcCTvoADEUM4YUCgXJWajQaEC7lisnirHCF/0ktgsso5AsS9C6jO5NFKDqq8Uar4hlsi
	 3TNgRPIj0j7qEaa/VEwm1TuO80AmYvYZ6EYjlQnu9MmYM9EDIPXSgrC/CBnfu0b9kIyZ6
	 bnt9G7ifxvqkZvISwTbV73oa5zw4l0NvedPnlU6C3foZJoMF8jLs10KGCGsmVDcyHdvTJ
	 TaOXrRrqQVA0jhDmh0xIXos1wgw/B+VxutR0K3wXcp/08msHvoqXfWoX6R3lG253dbhOd
	 8V1HI2DvrbT8TpheSzetmbAzHUbJY/hGrlCBvGA79M6IjgsfcXbxH/ZnoQVImxYI2gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=QveLEn4B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BD1606A32E
	for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 00:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=QveLEn4B
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797292806;
	b=AEVv8B+fkDlut5fyjB6CHpMrAkloaV5CkBBnp7CVPVi+Ff90EC2Lb0W/roJUkc553v7a
	 AUqznHJD+PXUelkawDz1KmPtZPbp2nm7kR2xaB9dx1ZFnCUXdyr/KLjj6A0GwQySNZ8fm
	 iFt/mr/H1cUaxZhco3Ya8UkRsSM76PysxIOmInnYHTb63X3oo6Dy+jFtUV7fLqw4S0KJT
	 iqayytLdgV2VdclZc4WJadJtoI1FJufLcUSjHyXAhbwQ6scnoy/KfRMeNGVIElS1ZgdDs
	 hGICEFtySSVhOtFegiN5xmqYSPvi1kF5bYvhYI7vypXEmrt2731N9jOFrY9otaIw24g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797292806;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=A0G4nQxOtEkJJTatEFR/Y62zYOWi++yfTh/emLcUVrU=;
	b=u2Ki7EIRJXIY6ePS/OqnzLyc04EhuqNEps/WQw5uyU/LlBfXZoiEH71n5jCoFCSqzFFo
	 +P7lxMhvWcaTtaNDDMmKl++7qgDf8WW13AsN0nflq13jaVHQoEbY/zRu+C5GBzgxjuozo
	 DiBsy1fOJ1TWVSG417QkzgtK9GTCIwvNPH33kffbo2/sbQPMgmV1sdV/Z7FMcXyXErY5P
	 Rz9cW5gZQ98s2iuQIbMHzFE/fDgwP7BMWYkbCntO/TJn1riLA0VrS8xOMiAyIITEb9wy6
	 AKBlVzPDn4NBRGSWWlCLrjIhjAhOGJJHQvjq9RXMl/l1Y+dg0m4ohKhH4nITjwumoNg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BD7581F01567;
	Tue, 15 Dec 2026 00:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1797292806; bh=A0G4nQxOtEkJJTatEFR/Y62zYOWi++yfTh/emLcUVrU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QveLEn4BER0bcMLtE1RS5HIC+t1ykZyMZe/SX3nbJDN89937il6yTnnbGweHXBQKW
	 RComfbSy8ChNK4QXrUD2C7c3PRq9PJVR7zpwGTyEMpptsbwiBRnrvGtrW8JtjdTrHs
	 8yEgazOoZnRWX8pOiymC642KjgQFd8O2r4gQdVQ0=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4536853E12;
	Tue, 15 Dec 2026 00:00:05 +0000 (UTC)
From: Alvin Sun <alvin.sun@linux.dev>
Date: Tue, 15 Dec 2026 07:47:46 +0800
Subject: [PATCH v8 3/9] rust: sync: arc: relax `ForeignOwnable` for
 `Arc<T>`
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-tyr-ioctls-v8-3-d37cfdea70e6@linux.dev>
References: <20261215-tyr-ioctls-v8-0-d37cfdea70e6@linux.dev>
In-Reply-To: <20261215-tyr-ioctls-v8-0-d37cfdea70e6@linux.dev>
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Lyude Paul <lyude@redhat.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: Sami Tolvanen <samitolvanen@google.com>, rust-for-linux@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, Ke Sun <sunke@kylinos.cn>, 
 Alvin Sun <alvin.sun@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797292802; l=1389;
 i=alvin.sun@linux.dev; s=20260317; h=from:subject:message-id;
 bh=E65clxOu/qjNbqNDrRBBfaWHB/W/gvw7JStoVkgnAT4=;
 b=w2DKhRsja63IjAifuSACh6XDDd37c1jaaudC8ifsFT1fe1ZTohYuwIvspdgy8rs5YwAvAySPa
 Yb0ulueu5S3AUl2o6go22Bu2vF9IjO26K+sDnNYVzVwN92FN1kXLhCR
X-Developer-Key: i=alvin.sun@linux.dev; a=ed25519;
 pk=CHcwQp8GSoj25V/L1ZWNSQjWp9eSIb0s9LKr0Nm3WuE=
X-Endpoint-Received: by B4 Relay for alvin.sun@linux.dev/20260317 with
 auth_id=684

Drop the `'static` bound so that refcounted values borrowing from a
driver registration scope can be foreign-owned by the XArray
abstraction.

Signed-off-by: Alvin Sun <alvin.sun@linux.dev>
Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
Reviewed-by: Gary Guo <gary@garyguo.net>
---
 rust/kernel/sync/arc.rs | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/rust/kernel/sync/arc.rs b/rust/kernel/sync/arc.rs
index 8ae0fe6f19ec0..9b582a815f888 100644
--- a/rust/kernel/sync/arc.rs
+++ b/rust/kernel/sync/arc.rs
@@ -363,11 +363,17 @@ pub fn into_unique_or_drop(this: Self) -> Option<Pin<UniqueArc<T>>> {
 
 // SAFETY: The pointer returned by `into_foreign` was originally allocated as an
 // `KBox<ArcInner<T>>`, so that type is what determines the alignment.
-unsafe impl<T: 'static> ForeignOwnable for Arc<T> {
+unsafe impl<T> ForeignOwnable for Arc<T> {
     const FOREIGN_ALIGN: usize = <KBox<ArcInner<T>> as ForeignOwnable>::FOREIGN_ALIGN;
 
-    type Borrowed<'a> = ArcBorrow<'a, T>;
-    type BorrowedMut<'a> = Self::Borrowed<'a>;
+    type Borrowed<'a>
+        = ArcBorrow<'a, T>
+    where
+        T: 'a;
+    type BorrowedMut<'a>
+        = Self::Borrowed<'a>
+    where
+        T: 'a;
 
     fn into_foreign(self) -> *mut c_void {
         ManuallyDrop::new(self).ptr.as_ptr().cast()

-- 
2.43.0


