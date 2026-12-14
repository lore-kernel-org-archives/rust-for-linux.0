Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797292810;
	b=JYXhzcmpRk//30nSI858nVU4eZu1aG+Wff/aPfVgwtfZR3a1HREp9mOksmHgPcQ4yNhr
	 Jb9sBsr5FpGppDwNdIFdbIf9jOZxUgycO/O3B7BIwti4IgQp+CvTZXWtVay3dA81d7HL0
	 nRnop1S5rWY/FnOPn3VU2NS4Cw+xDFh1kJqtiBUdICMrOp3cEZ+8Qjfe8HydqiSlGHXni
	 ULpPUkQtNb0XF03mUKbq4Uo8Vk4rBsmn0uFpyy/xjinC/kdflHxLoRVXRjlh6ZvPwExcE
	 oRwBarRhz8xuA7fZxAaetKqr1YlN+t0h00CEDfO5BJcFtyXvCspIBJ5lnarKTSW2ezQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292810;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=nhxmwINEwTkxBuSE6XET0uCaXQcPFeMtxPdSFiGOPaw=;
	b=LKUmPD1qpqTBrtKUWB3u4NN501GjkTm2TVW9F2fj2iJD8IzfPfSQ6x60qRyQFgmXqvJT
	 dQIMzlN5B0w04G+kcR8lZtLINzUP+kS+QyfbbM7yYt8fRkZ3jgokYMK65ImGvk+whHFWI
	 gOwuVbJ8wP+I4gbbwKScpqDLYY+h8WQSdZSTg/gYeLN+Isoa/AcDx1sTZniWoTmkLrAAn
	 pVbaQsMdtQ+QPM6OIq05wbJwr7Z5IaBUcv8gVleyOuXDWPknDyT2sFUM3tkDtkohyX4a1
	 45vBeweVLC+VrvbA2osu5Un4g3TgmrHDCnsdNRfxzvCd/Zg6ynAleMOHC+VErfIKUAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=TdICdib4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E84F606A68D
	for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 00:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=TdICdib4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797292810;
	b=c/cc1SiPZZlcStDW4H5R41ZuLlqVeTtspyQTKy8H8vW3ADGD1EWdKT0x1eV5jMhKZsT+
	 Lik3jT9eaODrjWakoVaL0pR17v8BSvH6JqPsanN0QTj54k7CXeaesFUVsCR0eE4bhBCo6
	 JRFo/YRMseW/3YtOa6Uq1WoLUygDBe6m9xddXYbi7hXhMguyRtGq5/shHvZhGIDQPloXi
	 WYnfX23PC0z3JeyKx63PS0qhSozuslQQXgz2FVMGaolC+CNZFFGEt0QXkW6jqhZ+k8uSa
	 l5S0FRJykbAuNwE2900cpfE/k+MFNgvg9CAC4FquGNqceuTIW2RNNmvPIoT4Vte+Qjw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797292810;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=nhxmwINEwTkxBuSE6XET0uCaXQcPFeMtxPdSFiGOPaw=;
	b=k3DdVTwUAt51oItXLbMGMGMBe8c8YHFvtpVWr/WygMYNJWjw31HD0cCjDiyj3s+T6EZA
	 VCr7OWZYdAW1IHgZ09mzfEnVjjzSK+wF6e2RBuNRfIc28/2bVUBIaQlJc7lIbpj97eOb9
	 6fWJx4tAwmg6sTjgRf8JVmxbf+HKdwV75RV/CNRVhpasrIQEOxNb2J0LnsdIo7KGYSz2F
	 wAoCEgSVH2sRsxaE+4JQaiGvFRBjeE0E2TxIDyn2b6gxICT0AUDeezah8Q/nrCctS6qrK
	 gSrh0OAPAIQC7bx8pSCdtn84TOXQ7mOVJk2ut3Ex9j3uYK0GaG25sJ1VQX86n/0+kpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6205D1F0156A;
	Tue, 15 Dec 2026 00:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1797292810; bh=nhxmwINEwTkxBuSE6XET0uCaXQcPFeMtxPdSFiGOPaw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TdICdib4I1GQ+7rLGqp1DesNz5nLOe7HLburwX5s4JOZwWGqyCc+UKVkgPDK6QGiE
	 iAoSaVuDFyTWoV0wYHy42QzIbbe1GKGaww6iSkJ2n3olPT1ADdXUrd0xrSNA0zImxY
	 AHLfyPi5gXfsw019iabqQuHKFn8bm8JU3WP0Jx5A=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 12EFB53E22;
	Tue, 15 Dec 2026 00:00:06 +0000 (UTC)
From: Alvin Sun <alvin.sun@linux.dev>
Date: Tue, 15 Dec 2026 07:47:50 +0800
Subject: [PATCH v8 7/9] drm/tyr: honor the WB_MMAP BO flag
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
Message-Id: <20261215-tyr-ioctls-v8-7-d37cfdea70e6@linux.dev>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797292803; l=1528;
 i=alvin.sun@linux.dev; s=20260317; h=from:subject:message-id;
 bh=KFWi6UFvFTvg8boV+bPQZMec85rbLI2ZO2Xd1E8L8oI=;
 b=WSb0zUrGk8XzLSqhMRb3AcWbsJ0n9awA18QN0RS87UbCfYas6cvf4BWcSyTQiHKu63Ms1vsoa
 pE3bCF3MpQfCMogwM0LiRIWXX80oMjjk1gFskdkjbsVSfKMd0KqfQK+
X-Developer-Key: i=alvin.sun@linux.dev; a=ed25519;
 pk=CHcwQp8GSoj25V/L1ZWNSQjWp9eSIb0s9LKr0Nm3WuE=
X-Endpoint-Received: by B4 Relay for alvin.sun@linux.dev/20260317 with
 auth_id=684

Tyr maps every BO write-combine, which only helps sequential
writes; reads and non-sequential writes are slow. Honor
DRM_PANTHOR_BO_WB_MMAP so userspace can choose write-back caching
for CPU-heavy buffers, as Panthor does.

Userspace is responsible for cache maintenance of WB_MMAP mappings.

Signed-off-by: Alvin Sun <alvin.sun@linux.dev>
---
 drivers/gpu/drm/tyr/gem.rs | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tyr/gem.rs b/drivers/gpu/drm/tyr/gem.rs
index a4ee354cf3945..a89dd85fbc266 100644
--- a/drivers/gpu/drm/tyr/gem.rs
+++ b/drivers/gpu/drm/tyr/gem.rs
@@ -19,6 +19,7 @@
     page::PAGE_SIZE,
     prelude::*,
     sync::aref::ARef, //
+    uapi,             //
 };
 
 use crate::{
@@ -69,6 +70,11 @@ fn create_imported(_dev: &TyrDrmDevice, _size: usize) -> impl PinInit<Self, Erro
 /// Type alias for Tyr GEM buffer objects.
 pub(crate) type Bo = gem::shmem::Object<BoData>;
 
+/// Returns whether a BO should be mapped write-combine.
+pub(crate) fn should_map_wc(flags: u32) -> bool {
+    flags & uapi::drm_panthor_bo_flags_DRM_PANTHOR_BO_WB_MMAP == 0
+}
+
 /// Create a new GEM buffer object.
 #[expect(dead_code)]
 pub(crate) fn new_object(
@@ -87,7 +93,7 @@ pub(crate) fn new_object(
         ddev,
         aligned_size,
         shmem::ObjectConfig {
-            map_wc: true,
+            map_wc: should_map_wc(flags),
             parent_resv_obj: None,
         },
         BoCreateArgs { flags },

-- 
2.43.0


