Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410699;
	b=Nbd/tcASyvaf1JVCvrSpb25mKzKJOtap9PhXf9y2lH99/jNYUGYI6/hjo0Tsv9j7jG35
	 PUBk0deFeQQ87R4Oir8IhvGyHdDtvNA1h0kLyn53C6hDK5aEuvHmkYTmTusLLPc/acvXN
	 Is4qwcW6ULmARoVMUGh1jH4dq5VB8/38yMpBMVeTO4nIbXRmL6tmiNJXeFtf5dXQIw9/u
	 BR9/QQYKzXY9gKhO27NUGJXX9xmGXJPFKfnih05qq8EBsXnEa1SzqC7u0o79aOlSjjOSD
	 xtGjkY1NTpGwaEu3YnRvHZqlwiqhOO3nRnZBoOFguHnYUM7HmIGxw/WHCjH8vwsE5Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410699;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:Date:Subject:
	 MIME-Version:Message-Id:References:In-Reply-To:To:Cc:
	 X-Developer-Signature:X-Developer-Key:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=coi+ahvqTTbOePcFMnamFSXedo2QVeg30iZ2TLXWzw0=;
	b=Vv/vF2FqKWPgoeGIh9tsZOjkL1L09jbDIAyZyVrznp5rxAz0NuKEMx4IjdpBJnTjbBoR
	 XSPk6oD7yCCGqBBMznkm7N4x96E8NYTjZszyLxmOxDfCKAndsTB8Q1gFuwX+2Ko+HxtJM
	 jszhMb7DfVPt1FytH1WY3F5ClaYpdE0rEwjxIGDuBzpHVS6nBEvHM3dOHb6RuUo6/+BYK
	 LZu5jKKIp2JW4SayqJZZVV54GPrI6Q0jGvtuGN1Ed7eh9ZMpJUOLttOB60eVXrtMm76s3
	 A42LLnOHscF41sevKWbKR6yFyf2M5/F2Jisge8OmrH1inf9E/bZujBdaqwTBG4uagYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X3pLRbIA;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163B8606A31F
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 08:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 163B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X3pLRbIA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797410697;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=coi+ahvqTTbOePcFMnamFSXedo2QVeg30iZ2TLXWzw0=;
	b=X3pLRbIAtvJBIcJXLMJ6Z7b7DtVxFjClbC9ad4/cHejIW52J0WJLIbA0FZSftqX9r+PHxw
	T/UwgJCL1afEBpu+VNFe9vGbyWfVu/m1v3zmgYxTHrzaal6ojv71EFAocqfIEODUffq0Ne
	0uGAmPiTntsq5u3LuC6fPMrzoL9Jkqs=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-672-n9HwrPaXPKCwSeSv-BYxKQ-1; Wed,
 16 Dec 2026 08:44:53 +0000
X-MC-Unique: n9HwrPaXPKCwSeSv-BYxKQ-1
X-Mimecast-MFC-AGG-ID: n9HwrPaXPKCwSeSv-BYxKQ_1797410691
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B72EC180049F;
	Wed, 16 Dec 2026 08:44:50 +0000 (UTC)
Received: from aesteve-thinkpadp1gen8.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2037418004FF;
	Wed, 16 Dec 2026 08:44:44 +0000 (UTC)
From: Albert Esteve <aesteve@redhat.com>
Date: Wed, 16 Dec 2026 09:44:21 +0100
Subject: [PATCH 3/7] rust: drm: add encoder abstraction
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261216-drm_bridge_bindings-v1-3-6d6239c260c0@redhat.com>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
In-Reply-To: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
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
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Igor Korotin <igor.korotin@linux.dev>
Cc: rust-for-linux@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Albert Esteve <aesteve@redhat.com>, mripard@kernel.org, 
 luca.ceresoli@bootlin.com
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797410662; l=2581;
 i=aesteve@redhat.com; s=20260827; h=from:subject:message-id;
 bh=9Q+PTkysAcoXvTxu8JlT76U8sc8HBqCU/9l8ckYd8Yk=;
 b=md0Om/qV56UpJGN2ugbIVfNOqhRsuLITpbSyeR8r+gPpOXkH7D4I+RABXU2b/2OL1KDBFOd5w
 luxQ4GvrPUfBbx81o9ZEn1lQME/F23M3cFgsKPVrK6eyZZw6wQq8g6i
X-Developer-Key: i=aesteve@redhat.com; a=ed25519;
 pk=zI2RBeZgocwYm3AkJW4CtjoJnKoDZrfBl1xe5Ed6h+U=
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-MFC-PROC-ID: fHqRIZl0E7ksiLKC-j5F7CGHNEG9-vwxEH94kqol9ew_1797410691
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Add a Rust abstraction for a DRM Encoder wrapping `struct drm_encoder`.
Used by the DRM bridge abstractions added in the following
patches as the encoder argument for bridge attach operations.

Since it is merely used as a raw pointer and owned by the
display driver, the Encoder does not need to expose anything
else for now.

Signed-off-by: Albert Esteve <aesteve@redhat.com>
---
 rust/bindings/bindings_helper.h |  1 +
 rust/kernel/drm/encoder.rs      | 33 +++++++++++++++++++++++++++++++++
 rust/kernel/drm/mod.rs          |  1 +
 3 files changed, 35 insertions(+)

diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helper.h
index 96f00809f32c..82e0806059bc 100644
--- a/rust/bindings/bindings_helper.h
+++ b/rust/bindings/bindings_helper.h
@@ -33,6 +33,7 @@
 #include <drm/drm_connector.h>
 #include <drm/drm_device.h>
 #include <drm/drm_drv.h>
+#include <drm/drm_encoder.h>
 #include <drm/drm_file.h>
 #include <drm/drm_gem.h>
 #include <drm/drm_gem_shmem_helper.h>
diff --git a/rust/kernel/drm/encoder.rs b/rust/kernel/drm/encoder.rs
new file mode 100644
index 000000000000..bc176175d1e2
--- /dev/null
+++ b/rust/kernel/drm/encoder.rs
@@ -0,0 +1,33 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! DRM encoder abstractions.
+//!
+//! C header: [`include/drm/drm_encoder.h`](srctree/include/drm/drm_encoder.h)
+
+use crate::{bindings, types::Opaque};
+
+/// A DRM encoder
+///
+/// # Invariants
+///
+/// The inner pointer is always a valid, non-null pointer to a `struct drm_encoder`.
+#[repr(transparent)]
+pub struct Encoder(Opaque<bindings::drm_encoder>);
+
+impl Encoder {
+    /// Creates a reference to a [`Encoder`] from a raw pointer.
+    ///
+    /// # Safety
+    ///
+    /// `ptr` must be a valid, non-null pointer to a `struct drm_encoder` that
+    /// remains valid for at least the lifetime `'a`.
+    pub unsafe fn from_raw<'a>(ptr: *mut bindings::drm_encoder) -> &'a Self {
+        // SAFETY: Caller guarantees `ptr` is valid and lives for `'a`.
+        unsafe { &*ptr.cast() }
+    }
+
+    /// Returns the raw pointer to the underlying `struct drm_encoder`.
+    pub fn as_raw(&self) -> *mut bindings::drm_encoder {
+        self.0.get()
+    }
+}
diff --git a/rust/kernel/drm/mod.rs b/rust/kernel/drm/mod.rs
index a0b1553d277a..67d97915740b 100644
--- a/rust/kernel/drm/mod.rs
+++ b/rust/kernel/drm/mod.rs
@@ -5,6 +5,7 @@
 pub mod connector;
 pub mod device;
 pub mod driver;
+pub mod encoder;
 pub mod file;
 pub mod gem;
 pub mod gpuvm;

-- 
2.55.0

